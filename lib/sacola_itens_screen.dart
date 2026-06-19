import 'package:flutter/material.dart';
import 'sacola_entrega_screen.dart';

class SacolaItensScreen extends StatelessWidget {
  const SacolaItensScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.keyboard_arrow_down), onPressed: () => Navigator.pop(context)),
        title: const Text('SACOLA'),
        centerTitle: true,
        actions: [TextButton(onPressed: (){}, child: const Text('Limpar', style: TextStyle(color: Colors.red)))],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Burger King - São Roque', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Adicionar mais itens', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500)),
                const SizedBox(height: 24),
                
                const Text('Itens adicionados', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                
                // Item
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 60, width: 60, color: Colors.orange[100], child: const Icon(Icons.fastfood, color: Colors.orange)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Whopper Barbecue Bacon', style: TextStyle(fontWeight: FontWeight.w500)),
                          const Text('R\$ 24,90', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Center(child: Text('Adicionar mais itens', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
                const Divider(height: 40),
                
                // Resumo Simples
                const Text('Resumo de valores', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _linhaResumo('Subtotal', 'R\$ 24,90'),
                _linhaResumo('Taxa de entrega', 'R\$ 6,99'),
                _linhaResumo('Taxa de serviço', 'R\$ 0,99'),
                const Divider(),
                _linhaResumo('Total', 'R\$ 32,88', negrito: true),
              ],
            ),
          ),
          
          // Botão Inferior
          Container(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SacolaEntregaScreen())),
              child: const Text('Continuar', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          )
        ],
      ),
    );
  }

  Widget _linhaResumo(String titulo, String valor, {bool negrito = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo, style: TextStyle(fontWeight: negrito ? FontWeight.bold : FontWeight.normal, color: Colors.grey[700])),
          Text(valor, style: TextStyle(fontWeight: negrito ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}