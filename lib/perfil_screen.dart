import 'package:flutter/material.dart';
import 'sacola_itens_screen.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // Cabeçalho
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 30, backgroundColor: Colors.pink[100], child: const Icon(Icons.face, color: Colors.pink)),
                        const SizedBox(width: 16),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Gabriel', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                            Text('Vem economizar com o Clube >', style: TextStyle(color: Colors.purple, fontSize: 13)),
                          ],
                        )
                      ],
                    ),
                  ),
                  const Divider(),
                  
                  // iFood Pago Card Simples
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('iFood Pago', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                        SizedBox(height: 8),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Pagamentos'), Icon(Icons.chevron_right)]),
                      ],
                    ),
                  ),
                  
                  // Lista de opções
                  _itemLista(Icons.chat_bubble_outline, 'Conversas'),
                  _itemLista(Icons.notifications_none, 'Notificações'),
                  _itemLista(Icons.favorite_border, 'Clube iFood'),
                  _itemLista(Icons.card_giftcard, 'Recompensas e Benefícios'),
                  _itemLista(Icons.person_outline, 'Conta'),
                ],
              ),
            ),
            
            // Reutilizando o banner da sacola
            _bannerSacola(context),
          ],
        ),
      ),
    );
  }

  Widget _itemLista(IconData icone, String titulo) {
    return ListTile(
      leading: Icon(icone, color: Colors.black87),
      title: Text(titulo),
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
      onTap: () {},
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