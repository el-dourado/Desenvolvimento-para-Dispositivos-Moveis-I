import 'dart:async';
import 'package:flutter/material.dart';
import 'sacola_itens_screen.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  // ── Banner (PageView com auto-scroll) ──────────────────────────────────────
  final PageController _bannerController = PageController();
  int _bannerAtual = 0;
  Timer? _bannerTimer;

  final List<_BannerData> _banners = const [
    _BannerData(cor: Color(0xFF1B8C34), titulo: 'Peça por\nR\$ 0,99',      subtitulo: 'Entrega grátis selecionada'),
    _BannerData(cor: Color(0xFFB91C1C), titulo: 'Promoções\nEspeciais',     subtitulo: 'Só hoje • Aproveite!'),
    _BannerData(cor: Color(0xFF6D28D9), titulo: 'Clube iFood\n−50% off',    subtitulo: 'Assine e economize'),
  ];

  // ── Promoções (scroll horizontal duplo — igual ao iFood) ──────────────────
  final List<_PromocaoData> _promocoes = const [
    _PromocaoData(nome: '50 Uni. Mini Salgados', precoAtual: 'R\$ 12,99', precoAntigo: 'R\$ 39,99', tempo: '42-52 min', icone: Icons.fastfood,     corFundo: Color(0xFFFEF3C7), corIcone: Color(0xFFD97706)),
    _PromocaoData(nome: 'X Burguer Especial',    precoAtual: 'R\$ 4,99',  precoAntigo: 'R\$ 20,99', tempo: '41-51 min', icone: Icons.lunch_dining,  corFundo: Color(0xFFFCE7F3), corIcone: Color(0xFFBE185D)),
    _PromocaoData(nome: 'Bowl Proteico Fit',     precoAtual: 'R\$ 18,90', precoAntigo: 'R\$ 32,00', tempo: '30-40 min', icone: Icons.eco,           corFundo: Color(0xFFDCFCE7), corIcone: Color(0xFF15803D)),
    _PromocaoData(nome: 'Pizza Grande 8 Fatias', precoAtual: 'R\$ 29,90', precoAntigo: 'R\$ 55,00', tempo: '35-45 min', icone: Icons.local_pizza,   corFundo: Color(0xFFFEE2E2), corIcone: Color(0xFFDC2626)),
    _PromocaoData(nome: 'Combo Japonês',         precoAtual: 'R\$ 39,90', precoAntigo: 'R\$ 68,00', tempo: '50-60 min', icone: Icons.set_meal,      corFundo: Color(0xFFEDE9FE), corIcone: Color(0xFF7C3AED)),
    _PromocaoData(nome: 'Açaí 500ml',            precoAtual: 'R\$ 14,90', precoAntigo: 'R\$ 24,00', tempo: '25-35 min', icone: Icons.icecream,      corFundo: Color(0xFFEFF6FF), corIcone: Color(0xFF1D4ED8)),
  ];

  // ── Lojas com cupom ───────────────────────────────────────────────────────
  final List<_LojaData> _lojas = const [
    _LojaData(nome: 'A Quinta',  cor: Color(0xFF7F1D1D)),
    _LojaData(nome: 'Big Jack',  cor: Color(0xFFCA8A04)),
    _LojaData(nome: 'Italiano',  cor: Color(0xFF78350F)),
    _LojaData(nome: 'Burgues',   cor: Color(0xFF111111)),
    _LojaData(nome: 'Saladas',   cor: Color(0xFF14532D)),
    _LojaData(nome: 'Parmê',     cor: Color(0xFF1E3A8A)),
  ];

  @override
  void initState() {
    super.initState();
    _iniciarAutoScroll();
  }

  void _iniciarAutoScroll() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      final proximo = (_bannerAtual + 1) % _banners.length;
      _bannerController.animateToPage(
        proximo,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGradeCategoria(),
                    const SizedBox(height: 8),
                    _buildCarrosselBanners(),
                    const SizedBox(height: 16),
                    _buildSecaoPromocoes(),
                    const SizedBox(height: 8),
                    _buildSecaoCupons(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
            _bannerSacola(context),
          ],
        ),
      ),
    );
  }

  // ── Top bar com endereço e notificação
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Text('R. Antônio Silva, 121',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Icon(Icons.keyboard_arrow_down, color: Colors.red, size: 20),
            ],
          ),
          Badge(
            label: const Text('1'),
            child: const Icon(Icons.notifications_none, color: Colors.red),
          ),
        ],
      ),
    );
  }

  // ── Grade de categorias (4×2) ─────────────────────────────────────────────
  Widget _buildGradeCategoria() {
    final categorias = [
      (Icons.restaurant,      'Restaurantes', Colors.orange),
      (Icons.shopping_basket, 'Mercados',     Colors.green),
      (Icons.card_giftcard,   'Clube iFood',  Colors.purple),
      (Icons.local_pharmacy,  'Farmácias',    Colors.redAccent),
      (Icons.pets,            'Pet shops',    Colors.brown),
      (Icons.bolt,            'Express',      Colors.red),
      (Icons.sports_bar,      'Bebidas',      Colors.amber),
      (Icons.shopping_bag,    'Shopping',     Colors.blue),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 8,
        children: categorias
            .map((c) => _itemCategoria(c.$1, c.$2, c.$3))
            .toList(),
      ),
    );
  }

  Widget _itemCategoria(IconData icone, String titulo, Color cor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icone, color: cor, size: 26),
        ),
        const SizedBox(height: 4),
        Text(
          titulo,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  // ── Carrossel de banners com PageView + dots + auto-scroll ────────────────
  Widget _buildCarrosselBanners() {
    return Column(
      children: [
        SizedBox(
          height: 130,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: _banners.length,
            padEnds: false,                      // cards encostam nas bordas
            pageSnapping: true,
            onPageChanged: (i) => setState(() => _bannerAtual = i),
            itemBuilder: (context, index) {
              final b = _banners[index];
              return Container(
                margin: EdgeInsets.only(
                  left: index == 0 ? 16 : 8,
                  right: index == _banners.length - 1 ? 16 : 8,
                ),
                decoration: BoxDecoration(
                  color: b.cor,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      b.titulo,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          height: 1.2),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      b.subtitulo,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.80), fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        // Dots indicadores
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            final ativo = i == _bannerAtual;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: ativo ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: ativo ? Colors.red : Colors.grey[350],
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }

  //Seção de promoções scroll horizontal, cards lado a lado
  Widget _buildSecaoPromocoes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cabecalhoSecao(titulo: 'Promoções com entrega grátis'),
        // O iFood exibe 2 itens empilhados por "coluna" de scroll.
        // Usamos SizedBox + GridView horizontal com crossAxisCount: 2.
        SizedBox(
          height: 170,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,        // 2 linhas empilhadas
              mainAxisExtent: 230,      // largura de cada card
              mainAxisSpacing: 12,      // espaço horizontal entre colunas
              crossAxisSpacing: 8,      // espaço vertical entre as linhas
            ),
            itemCount: _promocoes.length,
            itemBuilder: (context, index) => _cardPromocao(_promocoes[index]),
          ),
        ),
      ],
    );
  }

  Widget _cardPromocao(_PromocaoData p) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 60,
            height: 60,
            color: p.corFundo,
            child: Icon(p.icone, color: p.corIcone, size: 30),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                p.nome,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Text(p.precoAtual,
                      style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                  const SizedBox(width: 6),
                  Text(p.precoAntigo,
                      style: const TextStyle(
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                          fontSize: 11)),
                ],
              ),
              const SizedBox(height: 2),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                  children: [
                    TextSpan(text: '${p.tempo} • '),
                    const TextSpan(
                        text: 'Grátis',
                        style: TextStyle(
                            color: Colors.green, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  //  Seção de cupons (scroll horizontal com avatares circulares
  Widget _buildSecaoCupons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cabecalhoSecao(titulo: 'Cupom e entrega grátis', subtitulo: 'Use seu cupom aqui!'),
        SizedBox(
          height: 90,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _lojas.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) => _itemLoja(_lojas[index]),
          ),
        ),
      ],
    );
  }

  Widget _itemLoja(_LojaData l) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Anel externo cinza (borda) + avatar colorido interno
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300, width: 2),
          ),
          child: CircleAvatar(
            backgroundColor: l.cor,
            child: Text(
              l.nome[0],
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 60,
          child: Text(
            l.nome,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // Helpers 
  Widget _cabecalhoSecao({required String titulo, String? subtitulo}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.bold)),
              if (subtitulo != null)
                Text(subtitulo,
                    style:
                        const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Text('Ver mais',
              style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 13)),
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

// Data classes simples

class _BannerData {
  final Color cor;
  final String titulo;
  final String subtitulo;
  const _BannerData(
      {required this.cor, required this.titulo, required this.subtitulo});
}

class _PromocaoData {
  final String nome;
  final String precoAtual;
  final String precoAntigo;
  final String tempo;
  final IconData icone;
  final Color corFundo;
  final Color corIcone;
  const _PromocaoData({
    required this.nome,
    required this.precoAtual,
    required this.precoAntigo,
    required this.tempo,
    required this.icone,
    required this.corFundo,
    required this.corIcone,
  });
}

class _LojaData {
  final String nome;
  final Color cor;
  const _LojaData({required this.nome, required this.cor});
}