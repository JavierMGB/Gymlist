import SwiftUI

class Ejercicio: Identifiable, ObservableObject {
    let id = UUID()
    let nombre: String
    @Published var completado: Bool = false
    
    init(nombre: String) {
        self.nombre = nombre
    }
}

struct ContentView: View {
    @State private var ejercicios: [Ejercicio] = [
        Ejercicio(nombre: "Flexiones"),
        Ejercicio(nombre: "Sentadillas"),
        Ejercicio(nombre: "Abdominales"),
        Ejercicio(nombre: "Burpies"),
        Ejercicio(nombre: "Abdominales en V"),
        Ejercicio(nombre: "Elevacion de piernas"),
        Ejercicio(nombre: "Plancha"),
        Ejercicio(nombre: "Plancha lateral"),
        Ejercicio(nombre: "Parabrisas"),
        Ejercicio(nombre: "Saltos de estrella")
    ]
    
    @State private var mensaje: String = "¡Completa tus ejercicios diarios!"
    
    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(ejercicios) { ejercicio in
                        HStack {
                            Text(ejercicio.nombre)
                            Spacer()
                            Button(action: {
                                ejercicio.completado.toggle()
                                mensaje = ejercicio.completado ? "¡Buen trabajo!" : "Sigue esforzándote!"
                            }) {
                                Image(systemName: ejercicio.completado ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(ejercicio.completado ? .green : .gray)
                                    .font(.title2)
                            }
                        }
                    }
                }
                
                Text("Ejercicios completados: \(contadorCompletados())/\(ejercicios.count)")
                    .font(.headline)
                    .padding()
                
                Button(action: reiniciarEjercicios) {
                    Text("Reiniciar Ejercicios")
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.bottom)
                
                Text(mensaje)
                    .foregroundColor(.gray)
                    .padding(.bottom)
            }
            .navigationTitle("Ejercicios Diarios")
        }
    }
    
    func contadorCompletados() -> Int {
        ejercicios.filter { $0.completado }.count
    }
    
    func reiniciarEjercicios() {
        for ejercicio in ejercicios {
            ejercicio.completado = false
        }
        mensaje = "Ejercicios reiniciados"
    }
}

struct EjerciciosDiariosApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
