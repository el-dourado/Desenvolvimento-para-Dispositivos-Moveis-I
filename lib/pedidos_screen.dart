import 'package:flutter/material.dart';
import 'sacola_itens_screen.dart';

class PedidosScreen extends StatelessWidget {
  const PedidosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MEUS PEDIDOS', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Banner Canarinho iFood
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: Colors.yellow[300], child: const Icon(Icons.pets, color: Colors.orange)),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Resgatou?', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        Text('Acompanhe o Canarinho iFood aqui', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2. Lojas Preferidas (Lista Horizontal)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Suas preferidas por perto', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 130,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _lojaPreferida('Js Lanches e\nPastéis', Colors.red),
                  _lojaPreferida('Mcdonald\'s - São\nRoque (srd)', Colors.red[800]!),
                  _lojaPreferida('Villa Di Roma\nPizzaria e Esfiharia', Colors.black87),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Banner de Cupons Roxo
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(vertical: 16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('R\$ 50 em cupons aqui  >', style: TextStyle(color: Colors.purple, fontSize: 13, fontWeight: FontWeight.w500)),
              ),
            ),
            const SizedBox(height: 24),

            // 4. Histórico de Pedidos
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Histórico', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            
            // Item de Histórico 1 (Cancelado)
            _cardPedido(
              data: 'Ter, 31/03/2026',
              nomeLoja: 'Pizzaria O Dom da Pizza',
              status: 'Pedido cancelado',
              corStatus: Colors.grey,
              iconeStatus: Icons.cancel,
              itens: ['1  GRANDE (8 PEDAÇOS)'],
              acaoDireita: 'Ver detalhes',
            ),

            // Item de Histórico 2 (Concluído com Desconto)
            _cardPedido(
              data: 'Sáb, 28/03/2026',
              nomeLoja: 'Os Decididos Burguer House',
              status: 'Pedido concluído',
              corStatus: Colors.green,
              iconeStatus: Icons.check_circle,
              economia: 'Economia de R\$ 10,00 com este pedido',
              itens: ['1  Convicção Clássica', '1  Decisão Dupla'],
              acaoDireita: 'Adicione à sacola',
            ),
            
            const SizedBox(height: 32),
            _bannerSacola(context),
          ],
        ),
      ),
    );
  }

  // --- Widgets Auxiliares da Tela de Pedidos

  Widget _lojaPreferida(String nome, Color corLogo) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: corLogo,
            child: const Icon(Icons.storefront, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            nome,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _cardPedido({
    required String data,
    required String nomeLoja,
    required String status,
    required Color corStatus,
    required IconData iconeStatus,
    String? economia,
    required List<String> itens,
    required String acaoDireita,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(data, style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cabeçalho Loja
                Row(
                  children: [
                    CircleAvatar(backgroundColor: Colors.grey[300], radius: 16, child: const Icon(Icons.fastfood, size: 16, color: Colors.black54)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(child: Text(nomeLoja, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), overflow: TextOverflow.ellipsis)),
                              if (nomeLoja.contains('Pizza')) const Text(' CUPOM GRÁTIS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            ],
                          ),
                          Row(
                            children: [
                              Text(status, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                              const SizedBox(width: 4),
                              Icon(iconeStatus, color: corStatus, size: 12),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Economia Clube iFood (Opcional)
                if (economia != null) ...[
                  Row(
                    children: [
                      const Icon(Icons.diamond, color: Colors.purple, size: 12),
                      const SizedBox(width: 4),
                      Text(economia, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],

                // Lista de Itens do Pedido
                ...itens.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item, style: const TextStyle(fontSize: 13)),
                          // Bolinha para simular a foto do lanche/pizza
                          Container(width: 24, height: 24, decoration: BoxDecoration(color: Colors.orange[100], shape: BoxShape.circle)),
                        ],
                      ),
                    )).toList(),
                
                const Divider(height: 32),

                // Botões de Ação
                Row(
                  children: [
                    Expanded(
                      child: Center(child: Text('Ajuda', style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold, fontSize: 14))),
                    ),
                    Expanded(
                      child: Center(child: Text(acaoDireita, style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold, fontSize: 14))),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bannerSacola(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade300))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total sem a entrega', style: TextStyle(fontSize: 12, color: Colors.grey)),
              Text('R\$ 24,90 / 1 item', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SacolaItensScreen())),
            child: const Text('Ver sacola', style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }
}