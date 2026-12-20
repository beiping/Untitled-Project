import SwiftUI
//import Playgrounds
import AudioToolbox
import AVFoundation

struct ContentView: View {
    
    @State var allSpeechLangsInSystem: String = "X35636775645589696060897970709"
    
    @State var count: Int = 0
    
    var body: some View {
        
        
        Text(verbatim: versionStr)
            .lineLimit(2)
        
        Text(verbatim: "\(self.count)")
        
        Text(verbatim: self.allSpeechLangsInSystem)
        
//        TextField("", text: $allSpeechLangsInSystem)
            .lineLimit(nil)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(10.0)
        
            .onAppear(perform: {
                let s = Set(
                    AVSpeechSynthesisVoice.speechVoices()
                        .filter { !$0.identifier.contains(".eloquence.") && !$0.audioFileSettings.isEmpty }
                        .compactMap { $0.language.split(separator: "-").first.map(String.init) }
                        
                )
                
                let joined: String = s.joined()                    // ✅ String, "enf rde"-style blob
                allSpeechLangsInSystem    = s.sorted().joined(separator: ",")  // ✅ String, "de,en,fr"
                
                self.count = s.count
            })
            
    }
    
    
    var versionStr: String {
        
        let x = systemInfo()
        
        return x.name + "\n" + x.version
    }
}

#Preview {
    ContentView()
}

//#Playground {
//    _ = 1 + 2
//}
