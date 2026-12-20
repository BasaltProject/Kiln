#include "LuaCheck.hpp"

#include "Embedded.hpp"

#include <basalt/wire/io/FileIO.hpp>
#include <basalt/wire/lua/LuaSandbox.hpp>

#include <algorithm>
#include <iostream>

namespace fs = std::filesystem;

namespace basalt::kiln {

std::vector<std::string> luaSources(const fs::path& root) {
    std::vector<std::string> files;
    std::error_code error;
    for (auto it = fs::recursive_directory_iterator(root, fs::directory_options::skip_permission_denied, error);
         it != fs::recursive_directory_iterator(); it.increment(error)) {
        if (error) {
            break;
        }
        const std::string name = it->path().filename().string();
        if (name == "build" || name.starts_with(".")) {
            it.disable_recursion_pending();
            continue;
        }
        if (it->is_regular_file() && it->path().extension() == ".lua") {
            files.push_back(fs::relative(it->path(), root).generic_string());
        }
    }
    std::ranges::sort(files);
    return files;
}

std::vector<Diagnostic> verifyLua(const fs::path& root, const std::string& main) {
    std::vector<Diagnostic> found;
    if (!fs::is_regular_file(root / main)) {
        found.push_back({"plugin.toml", 0, "`main` names " + main + " and there is no such file"});
        return found;
    }
    const std::unique_ptr<wire::lua::LuaSandbox> sandbox = wire::lua::LuaSandbox::create("kiln");
    if (sandbox == nullptr) {
        found.push_back({main, 0, "the Lua parser could not start"});
        return found;
    }
    for (const std::string& file : luaSources(root)) {
        const std::optional<std::string> text = wire::io::fileIO::readText((root / file).string());
        if (!text.has_value()) {
            found.push_back({file, 0, "cannot read"});
            continue;
        }
        const auto compiled = sandbox->compile(*text, file);
        if (!compiled.has_value()) {
            std::string message = compiled.error().message;
            int line = 0;
            const std::string prefix = file + ":";
            if (message.starts_with(prefix)) {
                message.erase(0, prefix.size());
                line = std::atoi(message.c_str());
                const std::size_t colon = message.find(':');
                message.erase(0, colon == std::string::npos ? 0 : colon + 2);
            }
            found.push_back({file, line, message});
        }
    }
    return found;
}

std::expected<fs::path, std::string> checkLuaPlugin(const fs::path& root, const std::string& main, bool proxy) {
    std::string report;
    for (const Diagnostic& problem : verifyLua(root, main)) {
        report +=
            problem.file + (problem.line > 0 ? ":" + std::to_string(problem.line) : "") + ": " + problem.message + "\n";
    }
    if (!report.empty()) {
        return std::unexpected(report + "the scripts have errors");
    }
    const fs::path sdk = root / "build" / ".kiln" / "sdk" / "lua";
    for (const EmbeddedFile& file : kSdkFiles) {
        if (!file.path.starts_with("lua/") || file.path.ends_with("-proxy.lua") != proxy) {
            continue;
        }
        std::string name{file.path.substr(4)};
        if (proxy) {
            name.erase(name.size() - 10, 6);
        }
        const fs::path target = sdk / name;
        std::error_code error;
        fs::create_directories(target.parent_path(), error);
        if (!wire::io::fileIO::writeText(target.string(), std::string{file.contents})) {
            return std::unexpected("cannot write " + target.string());
        }
    }
    std::cerr << "kiln: checked " << luaSources(root).size() << " script(s) (Lua, nothing to compile)\n";
    return root / main;
}

} // namespace basalt::kiln
