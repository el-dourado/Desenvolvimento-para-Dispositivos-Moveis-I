import 'package:flutter/material.dart';
import 'sacola_pagamento_screen.dart';

class SacolaEntregaScreen extends StatefulWidget {
  const SacolaEntregaScreen({super.key});

  @override
  State<SacolaEntregaScreen> createState() => _SacolaEntregaScreenState();
}

class _SacolaEntregaScreenState extends State<SacolaEntregaScreen> {
  int _opcaoEntrega = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 18), onPressed: () => Navigator.pop(context)),
        title: const Text('SACOLA'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Abas visuais (Entrega / Retirada)
          Row(
            children: [
              Expanded(child: Container(decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.red, width: 2))), padding: const EdgeInsets.all(16), child: const Center(child: Text('Entrega', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))))),
              Expanded(child: Container(decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade300, width: 1))), padding: const EdgeInsets.all(16), child: const Center(child: Text('Retirada', style: TextStyle(color: Colors.grey))))),
            ],
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Entregar no endereço', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.location_on, color: Colors.black),
                  title: const Text('R. Padre Anchieta, 239'),
                  subtitle: const Text('Esplanada Mendes Moraes'),
                  trailing: const Text('Trocar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 16),
                
                const Text('Opções de entrega', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                
                // Opção 1
                Container(
                  decoration: BoxDecoration(border: Border.all(color: _opcaoEntrega == 1 ? Colors.black : Colors.grey.shade300, width: _opcaoEntrega == 1 ? 1.5 : 1), borderRadius: BorderRadius.circular(8)),
                  child: RadioListTile(
                    activeColor: Colors.red,
                    value: 1,
                    groupValue: _opcaoEntrega,
                    onChanged: (val) => setState(() => _opcaoEntrega = val as int),
                    title: const Text('Padrão', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Hoje, 10 - 25min'),
                    secondary: const Text('R\$ 6,99', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Opção 2
                Container(
                  decoration: BoxDecoration(border: Border.all(color: _opcaoEntrega == 2 ? Colors.black : Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
                  child: RadioListTile(
                    activeColor: Colors.red,
                    value: 2,
                    groupValue: _opcaoEntrega,
                    onChanged: (val) => setState(() => _opcaoEntrega = val as int),
                    title: const Text('Rápida', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Hoje, 6 - 21 min'),
                    secondary: const Text('R\$ 6,99\n+R\$ 3,00', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          
          // Botão Inferior
          Container(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SacolaPagamentoScreen())),
              child: const Text('Continuar', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          )
        ],
      ),
    );
  }
}