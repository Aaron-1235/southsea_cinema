import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';



const Movie testMovie1 = Movie(
  id: 'the dark knight',
  title: 'The Dark Knight',
  synopsis:
      'The Dark knight folows Batman, Police Lieutenant James Gordon and District Attorney Harvey Dent as they form an alliance to dismantle organised crime in Gotham city, only to have their plans upended by the criminal known as the Joker',
  ageRating: '18',
  screeningTime: 'Sunday 5th October  17:30',
  ticketPrice: 7.50,
  posterImagepath: 'assets/images/The_dark_knight.jpeg'
);

const Movie testMovie2 = Movie(
  id: "ocean's eleven",
    title: "Ocean's Eleven",
    synopsis:
        "Ocean's Eleven follows Danny Ocean, a charismatic thief and his partner-in-crime Rusty Ryan as they assemble a team of 11 specialist to rob money from a casino",
    ageRating: '18',
    screeningTime: 'Wednesday 8th October  20:30',
    ticketPrice: 7.50,
    posterImagepath: "assets/images/Ocean's Eleven.jpeg",
  );



void main() {
  setUp(() {
    CartRepository.instance.clear();
  });

  group('CartRepository tests', () {
    test('starts with empty basket and zero totals', () {
      final CartRepository cart = CartRepository.instance;
      expect(cart.getItems().length, 0);
      expect(cart.getTotalTickets(), 0);
      expect(cart.totalItemCount, 0);
      expect(cart.getSubtotal(), 0.0);
      expect(cart.getServiceCharge(), 0.0);
      expect(cart.getTotalDue(), 0.0);
    });

    test('adds tickets and calculates subtotal and service charge correctly', () {
      final CartRepository cart = CartRepository.instance;
      const CartItem item1 = CartItem(
        movie: testMovie1,
        quantity: 2,
      );
      const CartItem item2 = CartItem(
        movie: testMovie2,
        quantity: 1,
      );

      cart.addTickets(item1);
      cart.addTickets(item2);

      expect(cart.getItems().length, 2);
      expect(cart.getTotalTickets(), 3);
      expect(cart.totalItemCount, 3);
      expect(cart.getSubtotal(), 22.50);
      expect(cart.getServiceCharge(), 1.50);
      expect(cart.getTotalDue(), 24.0);
    });

    test('removes tickets correctly', () {
      final CartRepository cart = CartRepository.instance;
      const CartItem item = CartItem(
        movie: testMovie1,
        quantity: 1,
      );
      cart.addTickets(item);
      expect(cart.getItems().length, 1);

      cart.removeTickets(0);
      expect(cart.getItems().length, 0);
      expect(cart.getTotalDue(), 0.0);
    });
  });
}