#pragma once

#include "Plugin.hpp"

#include <expected>
#include <filesystem>
#include <string>
#include <vector>

namespace basalt::kiln {

/// The `.lua` files of a plugin folder, relative to it and sorted; `build/` and hidden folders are skipped.
[[nodiscard]] std::vector<std::string> luaSources(const std::filesystem::path& root);

/// Parses every script of the plugin and reports each syntax error with its file and line.
[[nodiscard]] std::vector<Diagnostic> verifyLua(const std::filesystem::path& root, const std::string& main);

/// What `kiln build` does for a Lua plugin: checks the scripts and writes the editor definitions, returns `main`.
[[nodiscard]] std::expected<std::filesystem::path, std::string> checkLuaPlugin(const std::filesystem::path& root,
                                                                               const std::string& main, bool proxy);

} // namespace basalt::kiln
