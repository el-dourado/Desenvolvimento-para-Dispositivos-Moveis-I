import 'package:flutter/material.dart';
import 'sacola_itens_screen.dart';

class BuscaScreen extends StatelessWidget {
  const BuscaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Barra de pesquisa
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'O que vai pedir hoje?',
                  prefixIcon: const Icon(Icons.search, color: Colors.red),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                ),
              ),
            ),
            
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const Text('Conveniência', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  // Grid Conveniência
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 2.5,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    children: [
                      _cardBusca('Farmácia', Colors.orange),
                      _cardBusca('Mercado', Colors.green[800]!),
                      _cardBusca('Bebidas', Colors.orange[800]!),
                      _cardBusca('Corridas', Colors.black),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Restaurantes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  // Grid Restaurantes
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 2.5,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    children: [
                      _cardBusca('Super Restaurantes', Colors.red[900]!),
                      _cardBusca('Gourmet', Colors.grey[800]!),
                      _cardBusca('Pizza', Colors.orange),
                      _cardBusca('Lanches', Colors.deepOrange),
                      _cardBusca('Japonesa', Colors.pink[300]!),
                      _cardBusca('Brasileira', Colors.orangeAccent),
                    ],
                  ),
                ],
              ),
            ),
            
            // Banner "Ver Sacola" flutuante
            _bannerSacola(context),
          ],
        ),
      ),
    );
  }

  Widget _cardBusca(String titulo, Color cor) {
    return Container(
      decoration: BoxDecoration(color: cor, borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.all(8),
      alignment: Alignment.topLeft,
      child: Text(titulo, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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