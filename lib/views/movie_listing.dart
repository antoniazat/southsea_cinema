import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/widgets/basket_button.dart';
import 'package:southsea_cinema/widgets/bookings_button.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class MovieListing extends StatelessWidget {
  final Movie movie;

  const MovieListing({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle, style: cinemaHeaderStyle),
        actions: const [BookingsButton(), BasketButton()],
      ),
      drawer: const NavDrawer(),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                movie.posterImagePath,
                height: 240,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              Text(
                '${movie.title} (${movie.ageRating})',
                style: const TextStyle(fontSize: 25),
              ),
              const SizedBox(height: 12),
              Text('${movie.duration}  |  ${movie.formattedPrice} per ticket'),
              const SizedBox(height: 20),
              Text(movie.synopsis),
              const SizedBox(height: 32),
              const Text(
                'Select quantities (up to 5 people in total)',
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 16),
              BookingWidget(movie: movie),
            ],
          ),
        ),
      ),
    );
  }
}

class BookingWidget extends StatefulWidget {
  final Movie movie;

  const BookingWidget({super.key, required this.movie});

  @override
  State<BookingWidget> createState() => _BookingWidgetState();
}

class _BookingWidgetState extends State<BookingWidget> {
  int _ticketQuantity = 1;
  String _confirmationMessage = '';

  void _addToBasket() {
    if (_ticketQuantity > 0) {
      final CartItem item = CartItem(
        movie: widget.movie,
        ticketQuantity: _ticketQuantity,
      );
      CartRepository.instance.addItem(item);
      setState(() {
        _confirmationMessage =
            'Added $_ticketQuantity ${widget.movie.title} ticket(s) to basket';
      });
    } else {
      setState(() {
        _confirmationMessage = 'Please select at least 1 movie';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order ${widget.movie.title}',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
        DropdownButton<int>(
          value: _ticketQuantity,
          onChanged: (int? value) {
            if (value != null) {
              setState(() {
                _ticketQuantity = value;
              });
            }
          },
          items: const [
            DropdownMenuItem(value: 1, child: Text('1 Person')),
            DropdownMenuItem(value: 2, child: Text('2 People')),
            DropdownMenuItem(value: 3, child: Text('3 People')),
            DropdownMenuItem(value: 4, child: Text('4 People')),
            DropdownMenuItem(value: 5, child: Text('5 People')),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Text(
              'Current order subtotal for ${widget.movie.title}:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Text(
              '£$widget.movie.pricing * _ticketQuantity',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton(
            label: 'Add to Basket',
            onPressed: _addToBasket,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _confirmationMessage,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// so his OrderScreen is my BookingWidget, and his OrderitemDisplay
// is my DropdownMenuItem
