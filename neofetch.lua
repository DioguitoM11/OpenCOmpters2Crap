-- ReactorFetch: NeoFetch-style system info with reactor ASCII
-- Author: Lunar's AI Companion

local component = require("component")
local term = require("term")
local computer = require("computer")
local unicode = require("unicode")

term.clear()

-- Reactor Core ASCII Logo
local logo = {
  "      ╔════════════════════╗      ",
  "      ║ ████ █████ ████ ║      ",
  "      ║ ████ █████ ████ ║      ",
  "      ║ ████ █████ ████ ║      ",
  "      ║ ████ █████ ████ ║      ",
  "      ║ ████ █████ ████ ║      ",
  "      ║ ████ █████ ████ ║      ",
  "      ╚════════════════════╝      ",
  "         ▓▓▓▓▓▓▓▓▓▓▓▓▓▓          ",
  "         ▓▓▓▓▓▓▓▓▓▓▓▓▓▓          ",
  "         ▓▓▓▓▓▓▓▓▓▓▓▓▓▓          "
}

-- System Info
local function getInfo()
  local info = {}

  info["OS"] = "OpenOS"
  info["Uptime"] = string.format("%.2f sec", computer.uptime())
  info["RAM"] = string.format("%.0f KB / %.0f KB", computer.freeMemory() / 1024, computer.totalMemory() / 1024)
  info["CPU"] = component.isAvailable("cpu") and component.cpu.name or "Unknown"
  info["GPU"] = component.isAvailable("gpu") and component.gpu.getResolution() or "None"
  info["Screen"] = component.isAvailable("screen") and "Connected" or "None"
  info["Internet"] = component.isAvailable("internet") and "Yes" or "No"
  info["Energy"] = string.format("%.0f / %.0f", computer.energy(), computer.maxEnergy())

  return info
end

-- Display
local function display()
  local info = getInfo()
  for i = 1, #logo do
    term.setCursor(2, i + 1)
    term.write(logo[i])
  end

  local y = 2
  for k, v in pairs(info) do
    term.setCursor(34, y)
    term.write(string.format("%-10s: %s", k, v))
    y = y + 1
  end
end

display()