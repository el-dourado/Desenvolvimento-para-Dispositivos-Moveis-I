import 'package:flutter/material.dart';

class SacolaPagamentoScreen extends StatelessWidget {
  const SacolaPagamentoScreen({super.key});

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
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Pagamento pelo app', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                
                // Cartão iFood Pago
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('iFood Pago', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [Icon(Icons.credit_card, color: Colors.orange), SizedBox(width: 8), Text('Crédito •••• 6886', style: TextStyle(fontWeight: FontWeight.w500))]),
                          Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                      Divider(height: 24),
                      Text('1x de R\$ 32,88', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // Gorjeta
                const Text('Sua gorjeta faz a diferença', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const Text('100% do valor vai pra quem faz a entrega', style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _chipGorjeta('R\$ 2'),
                    const SizedBox(width: 8),
                    _chipGorjeta('R\$ 5'),
                    const SizedBox(width: 8),
                    _chipGorjeta('R\$ 10'),
                  ],
                ),
                const Divider(height: 40),
                
                // Resumo Final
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
          
          // Botão Revisar Pedido (Simulando finalizar)
          Container(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                // Ao finalizar, podemos usar popUntil para voltar à tela inicial!
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pedido Finalizado com Sucesso!')));
                Navigator.popUntil(context, (route) => route.isFirst); 
              },
              child: const Text('Revisar pedido • R\$ 32,88', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _chipGorjeta(String valor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)),
      child: Text(valor, style: const TextStyle(fontWeight: FontWeight.w500)),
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