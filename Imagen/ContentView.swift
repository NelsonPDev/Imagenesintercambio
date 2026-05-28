import SwiftUI

struct ContentView: View {
    
    @State private var cambiarImagen = false
    
    var body: some View {
        VStack {
            
            Spacer()
            
            Image(cambiarImagen ? "Liy" : "Nelson")
                .resizable()
                .scaledToFill()
                .frame(width: 140, height: 140)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 4))
                .shadow(radius: 6)
            
            Text("Equipo 7")
                .font(.title)
                .bold()
            
            Text(cambiarImagen ? "Jose Adrian Liy Garcia" : "Nelson Enrique Perez Juan")
                .font(.body)
                .multilineTextAlignment(.center)
            
            Text(cambiarImagen ? "22270489" : "22270498")
                .font(.body)
            
            Text("Ingenieria en Sistemas")
                .font(.body)
            
            Text("S8A")
                .foregroundColor(.secondary)
            
            Button(action: {
                cambiarImagen.toggle()
            }) {
                Text("Cambiar Perfil")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(width: 220)
                    .background(Color.blue)
                    .cornerRadius(12)
                    .shadow(radius: 5)
            }
            .padding(.top, 20)
            
            Spacer()
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

#Preview {
    ContentView()
}
