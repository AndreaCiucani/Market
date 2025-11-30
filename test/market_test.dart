import 'package:market/market.dart';
import 'package:test/test.dart';

  //1. Classe Prodotto
   class Prodotto {
    String name;
    double price;

   Prodotto(this.name, this.price);
   }

  //2. Classe Carrello
   class Carrello {
    //lista privata di prodotti
    final spesa = <Prodotto> [
      Prodotto("Carne", 5),
      Prodotto("Verdure", 2.50),
      Prodotto("Frutta", 3),
      Prodotto("Uova", 2),
      Prodotto("Shampoo", 2.25),
      Prodotto("Gel", 1.70),
        ];

    //aggiungiProdotto(Prodotto p)
    void aggiungiProdotto(Prodotto p){
      spesa.add(p);
      print("Hai aggiunto ${p.name} al carrello");
    }
  
  
    //rimuoviProdotto(String nomeProdotto)
    void rimuoviProdotto(Prodotto p){
      final eliminazione = spesa.remove(p);
      if(eliminazione) {
        print("${p.name} è stato tolto dal carrello");
      } else {
        print("${p.name} non è presente nel carrello");
      }
    }

    //calcolaTotale()
    double calcolaTotale(){
    double totaleBase = spesa.fold(
        0.0,
        (sommaParziale, prodottoCorrente) => sommaParziale + prodottoCorrente.price 
      );
      if (totaleBase > 50){
        double sconto = totaleBase * 10 / 100;
        double totaleScontato = totaleBase - sconto;
        return totaleScontato;
      } else {
        return totaleBase;
      }
    }
    

    //mostraScontrino()
    void mostraScontrino(){
      for(var p in spesa) {
        print('${p.name}: € ${p.price.toStringAsFixed(2)}');
      }
      final totale = calcolaTotale();
      print('Totale Complessivo: € ${totale.toStringAsFixed(2)}');
      }
    
   }
   

void main() {


  test('1.Test della Classe Prodotto', () {
  
    final pasta = Prodotto("Pasta", 2);
   
    expect (pasta.name, "Pasta");
    expect (pasta.price, 2);
  });

  test('2. Test Carrello aggiunta prodotto', (){
      final mioCarrello = Carrello();
      final cioccolato = Prodotto("Cioccolato",1.75);
      mioCarrello.aggiungiProdotto(cioccolato);
      expect(mioCarrello.spesa.length, 7);
  });

  test('3. Test Carrello rimozione prodotto', (){
      final mioCarrello = Carrello();
      final patate = Prodotto ("Patate", 3);
      mioCarrello.aggiungiProdotto(patate);
      mioCarrello.aggiungiProdotto(patate);
      mioCarrello.aggiungiProdotto(patate);

      expect(mioCarrello.spesa.length, equals(9));

      mioCarrello.rimuoviProdotto(patate);
      
      expect(mioCarrello.spesa.length, equals(8));
  });

  test('4. Test Carrello somma totale', (){
      final mioCarrello = Carrello();
      final patate = Prodotto ("Patate", 3);
      mioCarrello.aggiungiProdotto(patate);
      final totale = mioCarrello.calcolaTotale();
      expect(totale, equals(19.45));

  });

  test('5. Test Carrello mostra scontrino con totale', (){
    final mioCarrello = Carrello();
      final patate = Prodotto ("Patate", 3);
      final tv = Prodotto("Tv", 200);
      mioCarrello.aggiungiProdotto(patate);
      mioCarrello.aggiungiProdotto(tv);
      final scontrino = mioCarrello.mostraScontrino();
  });
}
