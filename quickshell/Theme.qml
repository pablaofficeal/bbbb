pragma Singleton
import QtQuick
import Quickshell

// Палитра оболочки. Текущая тема переключается через Themes (services/Themes.qml)
Singleton {
    id: root
    property string current: "Emerald"

    // bg — фон панели/попапов; on — цвет текста на акценте
    readonly property var themes: [
        { name: "Emerald",     bg: "#0f1215", text: "#edf2f2", sec: "#c2cbcd", muted: "#7d898c", accent: "#48d69a", on: "#0d1712", yellow: "#ffd479", red: "#ff8799", blue: "#8fa8c8",
          term: { bg: "#11111b", fg: "#e6f4ff", sel: "#14b8a6", cursor: "#72f1d5",
                  c: ["#0b0c15","#d2556c","#7cd47b","#efb184","#6ca1f3","#b78df0","#69bcf4","#c0caf5","#39404a","#f7768e","#85e89d","#f4cf8d","#8fb9ff","#d9a3ff","#8fd3ff","#f0f3f6"] } },
        { name: "Catppuccin",  bg: "#1e1e2e", text: "#cdd6f4", sec: "#bac2de", muted: "#7f849c", accent: "#cba6f7", on: "#1e1e2e", yellow: "#f9e2af", red: "#f38ba8", blue: "#89b4fa",
          term: { bg: "#1e1e2e", fg: "#cdd6f4", sel: "#585b70", cursor: "#f5e0dc",
                  c: ["#45475a","#f38ba8","#a6e3a1","#f9e2af","#89b4fa","#f5c2e7","#94e2d5","#bac2de","#585b70","#f38ba8","#a6e3a1","#f9e2af","#89b4fa","#f5c2e7","#94e2d5","#a6adc8"] } },
        { name: "Tokyo Night", bg: "#1a1b26", text: "#c0caf5", sec: "#a9b1d6", muted: "#565f89", accent: "#7aa2f7", on: "#1a1b26", yellow: "#e0af68", red: "#f7768e", blue: "#7dcfff",
          term: { bg: "#1a1b26", fg: "#c0caf5", sel: "#283457", cursor: "#c0caf5",
                  c: ["#15161e","#f7768e","#9ece6a","#e0af68","#7aa2f7","#bb9af7","#7dcfff","#a9b1d6","#414868","#f7768e","#9ece6a","#e0af68","#7aa2f7","#bb9af7","#7dcfff","#c0caf5"] } },
        { name: "Gruvbox",     bg: "#282828", text: "#ebdbb2", sec: "#d5c4a1", muted: "#928374", accent: "#8ec07c", on: "#282828", yellow: "#fabd2f", red: "#fb4934", blue: "#83a598",
          term: { bg: "#282828", fg: "#ebdbb2", sel: "#504945", cursor: "#ebdbb2",
                  c: ["#282828","#cc241d","#98971a","#d79921","#458588","#b16286","#689d6a","#a89984","#928374","#fb4934","#b8bb26","#fabd2f","#83a598","#d3869b","#8ec07c","#ebdbb2"] } },
        { name: "Nord",        bg: "#2e3440", text: "#eceff4", sec: "#d8dee9", muted: "#7b88a1", accent: "#88c0d0", on: "#2e3440", yellow: "#ebcb8b", red: "#bf616a", blue: "#81a1c1",
          term: { bg: "#2e3440", fg: "#d8dee9", sel: "#434c5e", cursor: "#d8dee9",
                  c: ["#3b4252","#bf616a","#a3be8c","#ebcb8b","#81a1c1","#b48ead","#88c0d0","#e5e9f0","#4c566a","#bf616a","#a3be8c","#ebcb8b","#81a1c1","#b48ead","#8fbcbb","#eceff4"] } },
        { name: "Rosé Pine",   bg: "#191724", text: "#e0def4", sec: "#c5c2dc", muted: "#6e6a86", accent: "#ebbcba", on: "#191724", yellow: "#f6c177", red: "#eb6f92", blue: "#9ccfd8",
          term: { bg: "#191724", fg: "#e0def4", sel: "#403d52", cursor: "#524f67",
                  c: ["#26233a","#eb6f92","#31748f","#f6c177","#9ccfd8","#c4a7e7","#ebbcba","#e0def4","#6e6a86","#eb6f92","#31748f","#f6c177","#9ccfd8","#c4a7e7","#ebbcba","#e0def4"] } },
        { name: "Everforest",  bg: "#2d353b", text: "#d3c6aa", sec: "#c5b89c", muted: "#859289", accent: "#a7c080", on: "#2d353b", yellow: "#dbbc7f", red: "#e67e80", blue: "#7fbbb3",
          term: { bg: "#2d353b", fg: "#d3c6aa", sel: "#475258", cursor: "#d3c6aa",
                  c: ["#343f44","#e67e80","#a7c080","#dbbc7f","#7fbbb3","#d699b6","#83c092","#d3c6aa","#475258","#e67e80","#a7c080","#dbbc7f","#7fbbb3","#d699b6","#83c092","#d3c6aa"] } },
        { name: "Kanagawa",    bg: "#1f1f28", text: "#dcd7ba", sec: "#c8c093", muted: "#727169", accent: "#7e9cd8", on: "#1f1f28", yellow: "#e6c384", red: "#e46876", blue: "#7fb4ca",
          term: { bg: "#1f1f28", fg: "#dcd7ba", sel: "#2d4f67", cursor: "#c8c093",
                  c: ["#16161d","#c34043","#76946a","#c0a36e","#7e9cd8","#957fb8","#6a9589","#c8c093","#727169","#e82424","#98bb6c","#e6c384","#7fb4ca","#938aa9","#7aa89f","#dcd7ba"] } },
        { name: "Matte Black", bg: "#121212", text: "#eaeaea", sec: "#bebebe", muted: "#8a8a8d", accent: "#e68e0d", on: "#121212", yellow: "#f0c674", red: "#d35f5f", blue: "#8a9fb8",
          term: { bg: "#121212", fg: "#bebebe", sel: "#333333", cursor: "#eaeaea",
                  c: ["#333333","#d35f5f","#ffc107","#b91c1c","#e68e0d","#d35f5f","#bebebe","#bebebe","#8a8a8d","#b91c1c","#ffc107","#b90a0a","#f59e0b","#b91c1c","#eaeaea","#ffffff"] } },
        { name: "Osaka Jade",  bg: "#111c18", text: "#c1c497", sec: "#b2b48a", muted: "#53685b", accent: "#2dd5b7", on: "#111c18", yellow: "#e5c736", red: "#ff5345", blue: "#509475",
          term: { bg: "#111c18", fg: "#c1c497", sel: "#23372b", cursor: "#d7c995",
                  c: ["#23372b","#ff5345","#549e6a","#459451","#509475","#d2689c","#2dd5b7","#f6f5dd","#53685b","#db9f9c","#63b07a","#e5c736","#acd4cf","#75bbb3","#8cd3cb","#9eebb3"] } },
        { name: "Tokyo Storm", bg: "#24283b", text: "#c0caf5", sec: "#a9b1d6", muted: "#565f89", accent: "#bb9af7", on: "#24283b", yellow: "#e0af68", red: "#f7768e", blue: "#7dcfff",
          term: { bg: "#24283b", fg: "#c0caf5", sel: "#364a82", cursor: "#c0caf5",
                  c: ["#1d202f", "#f7768e", "#9ece6a", "#e0af68", "#7aa2f7", "#bb9af7", "#7dcfff", "#a9b1d6", "#414868", "#f7768e", "#9ece6a", "#e0af68", "#7aa2f7", "#bb9af7", "#7dcfff", "#c0caf5"] } },
        { name: "Catppuccin Latte", bg: "#eff1f5", text: "#4c4f69", sec: "#5c5f77", muted: "#8c8fa1", accent: "#8839ef", on: "#eff1f5", yellow: "#df8e1d", red: "#d20f39", blue: "#1e66f5",
          term: { bg: "#eff1f5", fg: "#4c4f69", sel: "#acb0be", cursor: "#dc8a78",
                  c: ["#5c5f77", "#d20f39", "#40a02b", "#df8e1d", "#1e66f5", "#ea76cb", "#179299", "#acb0be", "#6c6f85", "#d20f39", "#40a02b", "#df8e1d", "#1e66f5", "#ea76cb", "#179299", "#bcc0cc"] } },
        { name: "Dracula", bg: "#282a36", text: "#f8f8f2", sec: "#e2e2dc", muted: "#6272a4", accent: "#bd93f9", on: "#282a36", yellow: "#f1fa8c", red: "#ff5555", blue: "#8be9fd",
          term: { bg: "#282a36", fg: "#f8f8f2", sel: "#44475a", cursor: "#f8f8f2",
                  c: ["#21222c", "#ff5555", "#50fa7b", "#f1fa8c", "#bd93f9", "#ff79c6", "#8be9fd", "#f8f8f2", "#6272a4", "#ff6e6e", "#69ff94", "#ffffa5", "#d6acff", "#ff92df", "#a4ffff", "#ffffff"] } },
        { name: "One Dark", bg: "#282c34", text: "#abb2bf", sec: "#9da5b4", muted: "#5c6370", accent: "#61afef", on: "#282c34", yellow: "#e5c07b", red: "#e06c75", blue: "#56b6c2",
          term: { bg: "#282c34", fg: "#abb2bf", sel: "#3e4451", cursor: "#528bff",
                  c: ["#282c34", "#e06c75", "#98c379", "#e5c07b", "#61afef", "#c678dd", "#56b6c2", "#abb2bf", "#5c6370", "#e06c75", "#98c379", "#e5c07b", "#61afef", "#c678dd", "#56b6c2", "#ffffff"] } },
        { name: "Solarized", bg: "#002b36", text: "#eee8d5", sec: "#93a1a1", muted: "#586e75", accent: "#2aa198", on: "#002b36", yellow: "#b58900", red: "#dc322f", blue: "#268bd2",
          term: { bg: "#002b36", fg: "#839496", sel: "#073642", cursor: "#93a1a1",
                  c: ["#073642", "#dc322f", "#859900", "#b58900", "#268bd2", "#d33682", "#2aa198", "#eee8d5", "#002b36", "#cb4b16", "#586e75", "#657b83", "#839496", "#6c71c4", "#93a1a1", "#fdf6e3"] } },
        { name: "Monokai Pro", bg: "#2d2a2e", text: "#fcfcfa", sec: "#c1c0c0", muted: "#727072", accent: "#ffd866", on: "#2d2a2e", yellow: "#fc9867", red: "#ff6188", blue: "#78dce8",
          term: { bg: "#2d2a2e", fg: "#fcfcfa", sel: "#5b595c", cursor: "#fcfcfa",
                  c: ["#403e41", "#ff6188", "#a9dc76", "#ffd866", "#fc9867", "#ab9df2", "#78dce8", "#fcfcfa", "#727072", "#ff6188", "#a9dc76", "#ffd866", "#fc9867", "#ab9df2", "#78dce8", "#fcfcfa"] } },
        { name: "Ayu Mirage", bg: "#1f2430", text: "#cccac2", sec: "#b8b6ae", muted: "#707a8c", accent: "#ffcc66", on: "#1f2430", yellow: "#ffd173", red: "#f28779", blue: "#73d0ff",
          term: { bg: "#1f2430", fg: "#cccac2", sel: "#33415e", cursor: "#ffcc66",
                  c: ["#171b24", "#ed8274", "#87d96c", "#facc6e", "#6dcbfa", "#dabafa", "#90e1c6", "#c7c7c7", "#686868", "#f28779", "#d5ff80", "#ffd173", "#73d0ff", "#dfbfff", "#95e6cb", "#ffffff"] } },
        { name: "Material Ocean", bg: "#0f111a", text: "#c3cee3", sec: "#8f93a2", muted: "#464b5d", accent: "#82aaff", on: "#0f111a", yellow: "#ffcb6b", red: "#f07178", blue: "#89ddff",
          term: { bg: "#0f111a", fg: "#c3cee3", sel: "#1f2233", cursor: "#ffcc00",
                  c: ["#546e7a", "#ff5370", "#c3e88d", "#ffcb6b", "#82aaff", "#c792ea", "#89ddff", "#ffffff", "#546e7a", "#ff5370", "#c3e88d", "#ffcb6b", "#82aaff", "#c792ea", "#89ddff", "#ffffff"] } },
        { name: "Night Owl", bg: "#011627", text: "#d6deeb", sec: "#c5e4fd", muted: "#637777", accent: "#7fdbca", on: "#011627", yellow: "#ecc48d", red: "#ef5350", blue: "#82aaff",
          term: { bg: "#011627", fg: "#d6deeb", sel: "#1d3b53", cursor: "#80a4c2",
                  c: ["#011627", "#ef5350", "#22da6e", "#addb67", "#82aaff", "#c792ea", "#21c7a8", "#ffffff", "#575656", "#ef5350", "#22da6e", "#ffeb95", "#82aaff", "#c792ea", "#7fdbca", "#ffffff"] } },
        { name: "Synthwave 84", bg: "#262335", text: "#ffffff", sec: "#e0dfe6", muted: "#848bbd", accent: "#ff7edb", on: "#262335", yellow: "#fede5d", red: "#fe4450", blue: "#36f9f6",
          term: { bg: "#262335", fg: "#ffffff", sel: "#463465", cursor: "#ff7edb",
                  c: ["#262335", "#fe4450", "#72f1b8", "#fede5d", "#03edf9", "#ff7edb", "#03edf9", "#ffffff", "#614d85", "#fe4450", "#72f1b8", "#f97e72", "#03edf9", "#ff7edb", "#03edf9", "#ffffff"] } },
        { name: "Neon City", bg: "#0b0d17", text: "#e0e0ff", sec: "#b8b8e0", muted: "#6b6b9a", accent: "#ff2a6d", on: "#0b0d17", yellow: "#f9f871", red: "#ff4f4f", blue: "#05d9e8",
          term: { bg: "#0b0d17", fg: "#e0e0ff", sel: "#1c2a4a", cursor: "#05d9e8",
                  c: ["#123e7c", "#ff2a6d", "#00ff9f", "#f9f871", "#05d9e8", "#d300c4", "#0abdc6", "#d7d7d5", "#1c61c2", "#ff5c8a", "#5cffbf", "#fbfa9a", "#55e6f0", "#e04ddb", "#4fd3da", "#ffffff"] } },
        { name: "Rosé Pine Moon", bg: "#232136", text: "#e0def4", sec: "#c5c2dc", muted: "#6e6a86", accent: "#c4a7e7", on: "#232136", yellow: "#f6c177", red: "#eb6f92", blue: "#9ccfd8",
          term: { bg: "#232136", fg: "#e0def4", sel: "#44415a", cursor: "#59546d",
                  c: ["#393552", "#eb6f92", "#3e8fb0", "#f6c177", "#9ccfd8", "#c4a7e7", "#ea9a97", "#e0def4", "#6e6a86", "#eb6f92", "#3e8fb0", "#f6c177", "#9ccfd8", "#c4a7e7", "#ea9a97", "#e0def4"] } },
        { name: "Rosé Pine Dawn", bg: "#faf4ed", text: "#575279", sec: "#797593", muted: "#9893a5", accent: "#d7827e", on: "#faf4ed", yellow: "#ea9d34", red: "#b4637a", blue: "#56949f",
          term: { bg: "#faf4ed", fg: "#575279", sel: "#dfdad9", cursor: "#cecacd",
                  c: ["#f2e9e1", "#b4637a", "#286983", "#ea9d34", "#56949f", "#907aa9", "#d7827e", "#575279", "#9893a5", "#b4637a", "#286983", "#ea9d34", "#56949f", "#907aa9", "#d7827e", "#575279"] } },
        { name: "Gruvbox Light", bg: "#fbf1c7", text: "#3c3836", sec: "#504945", muted: "#928374", accent: "#af3a03", on: "#fbf1c7", yellow: "#b57614", red: "#9d0006", blue: "#076678",
          term: { bg: "#fbf1c7", fg: "#3c3836", sel: "#d5c4a1", cursor: "#3c3836",
                  c: ["#fbf1c7", "#cc241d", "#98971a", "#d79921", "#458588", "#b16286", "#689d6a", "#7c6f64", "#928374", "#9d0006", "#79740e", "#b57614", "#076678", "#8f3f71", "#427b58", "#3c3836"] } },
        { name: "Everforest Light", bg: "#fdf6e3", text: "#5c6a72", sec: "#708089", muted: "#939f91", accent: "#8da101", on: "#fdf6e3", yellow: "#dfa000", red: "#f85552", blue: "#3a94c5",
          term: { bg: "#fdf6e3", fg: "#5c6a72", sel: "#e6e2cc", cursor: "#5c6a72",
                  c: ["#5c6a72", "#f85552", "#8da101", "#dfa000", "#3a94c5", "#df69ba", "#35a77c", "#dfddc8", "#939f91", "#f85552", "#8da101", "#dfa000", "#3a94c5", "#df69ba", "#35a77c", "#5c6a72"] } },
        { name: "Kanagawa Dragon", bg: "#181616", text: "#c5c9c5", sec: "#a6a69c", muted: "#737c73", accent: "#8ba4b0", on: "#181616", yellow: "#c4b28a", red: "#c4746e", blue: "#8ea4a2",
          term: { bg: "#181616", fg: "#c5c9c5", sel: "#2d4f67", cursor: "#c8c093",
                  c: ["#0d0c0c", "#c4746e", "#8a9a7b", "#c4b28a", "#8ba4b0", "#a292a3", "#8ea4a2", "#c8c093", "#a6a69c", "#e46876", "#87a987", "#e6c384", "#7fb4ca", "#938aa9", "#7aa89f", "#c5c9c5"] } },
        { name: "Nightfox", bg: "#192330", text: "#cdcecf", sec: "#aeafb0", muted: "#71839b", accent: "#719cd6", on: "#192330", yellow: "#dbc074", red: "#c94f6d", blue: "#63cdcf",
          term: { bg: "#192330", fg: "#cdcecf", sel: "#2b3b51", cursor: "#cdcecf",
                  c: ["#393b44", "#c94f6d", "#81b29a", "#dbc074", "#719cd6", "#9d79d6", "#63cdcf", "#dfdfe0", "#575860", "#d16983", "#8ebaa4", "#e0c989", "#86abdc", "#baa1e2", "#7ad5d6", "#e4e4e5"] } },
        { name: "Carbonfox", bg: "#161616", text: "#f2f4f8", sec: "#b6b8bb", muted: "#6e6f70", accent: "#78a9ff", on: "#161616", yellow: "#ffd479", red: "#ee5396", blue: "#33b1ff",
          term: { bg: "#161616", fg: "#f2f4f8", sel: "#2a2a2a", cursor: "#f2f4f8",
                  c: ["#282828", "#ee5396", "#25be6a", "#08bdba", "#78a9ff", "#be95ff", "#33b1ff", "#dfdfe0", "#484848", "#f16da6", "#46c880", "#2dc7c4", "#8cb6ff", "#c8a5ff", "#52bdff", "#e4e4e5"] } },
        { name: "Vesper", bg: "#101010", text: "#ffffff", sec: "#a0a0a0", muted: "#505050", accent: "#ffc799", on: "#101010", yellow: "#ffc799", red: "#ff8080", blue: "#99ffe4",
          term: { bg: "#101010", fg: "#ffffff", sel: "#343434", cursor: "#ffc799",
                  c: ["#101010", "#f5a191", "#90b99f", "#e6b99d", "#aca1cf", "#e29eca", "#ea83a5", "#a0a0a0", "#7e7e7e", "#ff8080", "#99ffe4", "#ffc799", "#b9aeda", "#ecaad6", "#f591b2", "#ffffff"] } },
        { name: "Horizon", bg: "#1c1e26", text: "#e0e0e0", sec: "#cbced0", muted: "#6c6f93", accent: "#e95678", on: "#1c1e26", yellow: "#fac29a", red: "#e95678", blue: "#26bbd9",
          term: { bg: "#1c1e26", fg: "#e0e0e0", sel: "#2e303e", cursor: "#e95678",
                  c: ["#16161c", "#e95678", "#29d398", "#fab795", "#26bbd9", "#ee64ac", "#59e1e3", "#d5d8da", "#5b5858", "#ec6a88", "#3fdaa4", "#fbc3a7", "#3fc4de", "#f075b5", "#6be4e6", "#d5d8da"] } },
        { name: "Poimandres", bg: "#1b1e28", text: "#e4f0fb", sec: "#a6accd", muted: "#767c9d", accent: "#5de4c7", on: "#1b1e28", yellow: "#fffac2", red: "#d0679d", blue: "#89ddff",
          term: { bg: "#1b1e28", fg: "#e4f0fb", sel: "#303340", cursor: "#a6accd",
                  c: ["#1b1e28", "#d0679d", "#5de4c7", "#fffac2", "#89ddff", "#fcc5e9", "#add7ff", "#ffffff", "#a6accd", "#d0679d", "#5de4c7", "#fffac2", "#add7ff", "#fae4fc", "#89ddff", "#ffffff"] } },
        { name: "Moonlight", bg: "#222436", text: "#c8d3f5", sec: "#a9b8e8", muted: "#636da6", accent: "#82aaff", on: "#222436", yellow: "#ffc777", red: "#ff757f", blue: "#86e1fc",
          term: { bg: "#222436", fg: "#c8d3f5", sel: "#2d3f76", cursor: "#c8d3f5",
                  c: ["#1b1d2b", "#ff757f", "#c3e88d", "#ffc777", "#82aaff", "#c099ff", "#86e1fc", "#828bb8", "#444a73", "#ff757f", "#c3e88d", "#ffc777", "#82aaff", "#c099ff", "#86e1fc", "#c8d3f5"] } },
        { name: "Sakura", bg: "#1f1a24", text: "#f3e7f0", sec: "#d9c6d5", muted: "#8a7790", accent: "#ff9ec7", on: "#1f1a24", yellow: "#f6d59a", red: "#ff6b8b", blue: "#9bb8ff",
          term: { bg: "#1f1a24", fg: "#f3e7f0", sel: "#3d3046", cursor: "#ff9ec7",
                  c: ["#2a2430", "#ff6b8b", "#a8e6b4", "#f6d59a", "#9bb8ff", "#ff9ec7", "#9fe3e0", "#e6d6e3", "#5a4c60", "#ff8aa3", "#bff0c8", "#fae2b3", "#b4caff", "#ffb6d5", "#b5ece9", "#f3e7f0"] } },
        { name: "Hackerman", bg: "#0b0f0b", text: "#b8ffb8", sec: "#7fdc7f", muted: "#3f6f3f", accent: "#00ff66", on: "#0b0f0b", yellow: "#d7ff5f", red: "#ff5f5f", blue: "#5fffd7",
          term: { bg: "#0b0f0b", fg: "#b8ffb8", sel: "#1f3a1f", cursor: "#00ff66",
                  c: ["#0b0f0b", "#ff5f5f", "#00ff66", "#d7ff5f", "#5fffd7", "#87ff87", "#00d787", "#b8ffb8", "#3f6f3f", "#ff8787", "#5fff87", "#e5ff87", "#87ffe1", "#afffaf", "#5fffaf", "#e0ffe0"] } },
        { name: "Lumon", bg: "#0d1b2a", text: "#d9e6f2", sec: "#b0c4d8", muted: "#5c7590", accent: "#8ec5ff", on: "#0d1b2a", yellow: "#f2d48a", red: "#ef7a85", blue: "#6fd3e0",
          term: { bg: "#0d1b2a", fg: "#d9e6f2", sel: "#233c55", cursor: "#8ec5ff",
                  c: ["#132639", "#ef7a85", "#8fd6a3", "#f2d48a", "#8ec5ff", "#c2a8f0", "#6fd3e0", "#d9e6f2", "#3a5571", "#f29aa2", "#a8e2b8", "#f6e0a8", "#acd5ff", "#d3bff5", "#92e0ea", "#f0f6fb"] } },
        { name: "Retro 82", bg: "#1a120b", text: "#ffd7a0", sec: "#e0b880", muted: "#7a5c3a", accent: "#ff9f1c", on: "#1a120b", yellow: "#ffd166", red: "#ef476f", blue: "#06d6a0",
          term: { bg: "#1a120b", fg: "#ffd7a0", sel: "#3a2a1a", cursor: "#ff9f1c",
                  c: ["#1a120b", "#ef476f", "#a7c957", "#ffd166", "#ff9f1c", "#f78c6b", "#06d6a0", "#ffd7a0", "#7a5c3a", "#f26b8a", "#bfd97a", "#ffdc85", "#ffb347", "#f9a88a", "#3ee6b8", "#fff0d6"] } }
    ]
    readonly property var p: themes.find(t => t.name === current) ?? themes[0]

    function a(c, alpha) { return Qt.rgba(c.r, c.g, c.b, alpha) }
    readonly property color _bg: p.bg
    readonly property color _text: p.text

    // поверхности
    readonly property color bar:         a(_bg, 0.94)
    readonly property color island:      "transparent"
    readonly property color islandHover: a(_text, 0.07)
    readonly property color popup:       a(_bg, 0.93)
    readonly property color surface:     a(_text, 0.05)
    readonly property color surfaceHi:   a(_text, 0.09)
    readonly property color hover:       a(_text, 0.07)
    readonly property color line:        a(_text, 0.10)

    // текст
    readonly property color text:      p.text
    readonly property color secondary: p.sec
    readonly property color muted:     p.muted

    // акценты
    readonly property color accent:     p.accent
    readonly property color accentSoft: a(accent, 0.16)
    readonly property color accentLine: a(accent, 0.40)
    readonly property color accentDark: p.on
    readonly property color yellow:     p.yellow
    readonly property color red:        p.red
    readonly property color blue:       p.blue


    readonly property string font: "JetBrainsMono Nerd Font"
    readonly property int fontSize: 12

    readonly property int barHeight: 36
    readonly property int gap: 4
    readonly property int radius: 12
    readonly property int anim: 220
}
