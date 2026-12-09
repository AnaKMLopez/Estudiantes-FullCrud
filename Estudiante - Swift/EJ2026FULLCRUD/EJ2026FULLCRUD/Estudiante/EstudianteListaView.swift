//
//  EstudianteListaView.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import SwiftUI

struct EstudianteListaView: View {
    @EnvironmentObject var vm: EstudianteListaViewModel
    
    var body: some View {
        ZStack {
            List{
                ForEach(vm.estudiantes){ estudiante in
                    NavigationLink(destination:
                        EstudianteDetalleView(vm: EstudianteDetalleViewModel(estudiante: estudiante, store: vm.estudiantesStore))){
                        EstudianteBasicoView(estudiante: estudiante)
                    }
                }
                .onDelete{ (indexSet) in
                    Task {
                        await vm.BorrarElemento(index: indexSet)
                    }
                }
            }
            .navigationTitle("Estudiantes")
            .task {
                await vm.CargarEstudiantes()
            }
            
            if(vm.isLoading){
                Text("Cargando")
                    .padding(40)
                    .background(.green)
                    .font(.system(.title, design: .rounded))
                    .cornerRadius(10)
                    .opacity(0.7)
            }
            
            if vm.isDeleting{
                Text("Borrando")
                    .padding(40)
                    .background(.red)
                    .font(.system(.title, design: .rounded))
                    .cornerRadius(10)
                    .opacity(0.7)
            }
        }
        .toolbar {
            ToolbarItem(placement: ToolbarItemPlacement.navigationBarTrailing) {
                Button(action: {
                    vm.mostrarAgregar = true
                }) {
                    Text("Agregar")
                }
            }
        }
        .sheet(isPresented: $vm.mostrarAgregar)
        {
            EstudianteNuevoView()
        }
    }
}

struct EstudianteBasicoView: View {
    var estudiante: Estudiante
    var body: some View {
        HStack {
            VStack(alignment: .leading){
                Text("\(estudiante.firstName) \(estudiante.lastName)")
                    .font(.system(.largeTitle, design: .rounded))
                    .fontWeight(.black)
                Text(estudiante.major)
                    .font(.system(.subheadline, design: .rounded))
                    .fontWeight(.black)
            }
        }
    }
}

struct EstudianteListaView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
            EstudianteListaView().LoadAppEnviroment()
        }
    }
}
