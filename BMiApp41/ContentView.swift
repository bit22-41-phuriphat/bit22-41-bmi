//
//  ContentView.swift
//  BMIApp41
//
//  Created by USER922-41 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""
    
    @State var result:Double = 0
    @State var resultText = ""
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        result = w/(hm*hm)
        if(result < 18.5){
            resultText = "ผอม"
        }else if(result <= 22.99){
            resultText = "สมส่วน"
        }else if(result <= 24.99){
            resultText = "ท้วม"
        }else if(result <= 29.99){
            resultText = "อ้วน"
        }else if(result <= 39.99){
            resultText = "อ้วนมาก"
        }else{
            resultText = "อ้วนมากๆ"
        }
    }
    var body: some View {
        ZStack{
            LinearGradient(colors: [.black,.gray], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack{
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold()
                Text("คำนวณดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack{
                    Text("น้ำหนัก (kg)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกน้ำหนัก", text: $weight)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                HStack{
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง", text: $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                Button(action: {
                    CalBMI()
                },label: {
                    Text("คำนวณ BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                }).buttonStyle(.borderedProminent)
                
                    .padding()
                
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resultText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.black)
                .cornerRadius(12)
                
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                    HStack{
                        VStack(alignment: .leading){
                            Text("< 18.5")
                            Text("18.5-22.99")
                            Text("23-24.99")
                            Text("25-29.99")
                            Text("30-39.99")
                            Text("> 40")
                        }.foregroundStyle(.white)
                        VStack(alignment: .leading){
                            Text("ผอม")
                            Text("ปกติ")
                            Text("ท้วม")
                            Text("อ้วน")
                            Text("อ้วนมาก")
                            Text("อ้วนมากๆ")
                        }.foregroundStyle(.white)
                        VStack{
                            Text("+")
                            Text("น้อย")
                            Text("+")
                            Text("++")
                            Text("+++")
                            Text("++++")
                        }.foregroundStyle(.white)
                    }
                    .padding()
                    .frame(maxWidth:.infinity)
                    .background(.gray)
                    .cornerRadius(12)
                    
                }.padding()
            }
        }
    }}
    
#Preview {
    ContentView()
}
