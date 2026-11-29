import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class MovieListing extends StatefulWidget {
  final Movie movie;
  final int maxQuantity;

  const MovieListing({super.key, required this.movie, this.maxQuantity = 10});

  @override
  State<MovieListing> createState() {
    return _MovieListingState();
  }
}

class _MovieListingState extends State<MovieListing> {
  int _quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(appTitle, style: cinemaHeaderStyle),
          backgroundColor: cinemaSurface,
          iconTheme: const IconThemeData(color: cinemaBrand),
          elevation: 0,
        ),
        drawer: const NavDrawer(),
        body: SingleChildScrollView(
          child: Container(
            color: cinemaSurface,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.movie.title.toUpperCase()} (${widget.movie.ageRating})',
                  style: const TextStyle(
                    color: cinemaFontWhite,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Image.asset(widget.movie.posterImagepath, width: 130, fit: BoxFit.cover),
                const SizedBox(height: 12),
                const Text('Southsea Cinema Room', style: TextStyle(color: cinemaFontWhite, fontSize: 16)),
                Text(widget.movie.screeningTime, style: const TextStyle(color: cinemaFontWhite, fontSize: 16)),
                const SizedBox(height: 12),
                Text(widget.movie.synopsis, style: const TextStyle(color: cinemaFontWhite, fontSize: 16)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tickets (${widget.movie.formattedPrice} each)',
                      style: const TextStyle(color: cinemaFontWhite, fontSize: 16),
                    ),
                  ],
                ),
                  
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 600) {
                    return Row(
                      children: [
                        DropdownMenu<int>(
                          initialSelection: 0,
                          textStyle: const TextStyle(color: cinemaFontWhite),
                          onSelected: (value) {
                          setState(() {
                            _quantity = value ?? 0;
                        });
                    },
                    dropdownMenuEntries: [
                      DropdownMenuEntry(value: 0, label: '0'),
                      DropdownMenuEntry(value: 1, label: '1'),
                      DropdownMenuEntry(value: 2, label: '2'),
                      DropdownMenuEntry(value: 3, label: '3'),
                      DropdownMenuEntry(value: 4, label: '4'),
                      DropdownMenuEntry(value: 5, label: '5'),
                    ],
                  ),
                    ],
                  );
                  } else {
                    return Column(
                      children: [
                        DropdownMenu<int>(
                          initialSelection: 0,
                          textStyle: const TextStyle(color: cinemaFontWhite),
                          onSelected: (value) {
                            setState(() {
                              _quantity = value ?? 0;
                            });
                          },
                        dropdownMenuEntries: [
                          DropdownMenuEntry(value: 0, label: '0'),
                          DropdownMenuEntry(value: 1, label: '1'),
                          DropdownMenuEntry(value: 2, label: '2'),
                          DropdownMenuEntry(value: 3, label: '3'),
                          DropdownMenuEntry(value: 4, label: '4'),
                          DropdownMenuEntry(value: 5, label: '5'),
                        ],
                        ),
                        // Text(
                        //   'Adults (${widget.movie.formattedPrice})',
                        //   style: TextStyle(color: cinemaFontWhite),
                        //   ),
                        PrimaryButton(
                          label: 'Add to Order',
                          onPressed: () {
                            if (_quantity > 0) {
                              CartRepository.instance.addTickets(
                                CartItem(
                                  movie: widget.movie, 
                                  quantity: _quantity,
                                )  
                              );
                            }
                             
                            
                            setState(() {
                            //'The number of tickets selected is $_quantity';
                          });
                        },
                      )
                    ],
                  );
                }
              },
            )
            ,
          ]),
        )
      ));
  }
}
