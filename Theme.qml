pragma Singleton
import Quickshell

Singleton {
    readonly property string fontFamily: "JetBrainsMono Nerd Font"

    readonly property string colBg: colorQuantizer.colors[0]
    readonly property string colFg: colorQuantizer.colors[1]
    readonly property string colActive: colorQuantizer.colors[2]
    readonly property string colUnactive: colorQuantizer.colors[3]
    readonly property string colText: colorQuantizer.colors[4]
    readonly property string colWidget: colorQuantizer.colors[5]
    readonly property string colBar: colorQuantizer.colors[6]
    readonly property string colSound: colorQuantizer.colors[7]
    
    readonly property list<string> colorsList: colorQuantizer.colors

    ColorQuantizer {
      id: colorQuantizer
      source: Qt.resolvedUrl("/home/devaler/Downloads/fonddecran.jpg")
      depth: 3 // Will produce 8 colors (2³)
      rescaleSize: 64 // Rescale to 64x64 for faster processing
    }
}
// maybe use quantizer and/or oklab to automatize colorscheme
// https://quickshell.org/docs/v0.2.1/types/Quickshell/ColorQuantizer/
