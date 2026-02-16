import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_isolate_sample/models/movies.dart';
import 'package:flutter_isolate_sample/widgets/detail_widget.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _thumbnail(context),
            const SizedBox(height: 20),
            _title(context),
            const SizedBox(height: 2),
            _released(context),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'IMDB',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).imdbRating ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Plot',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).plot ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Genre',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).genre ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Duration',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).runtime ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Director',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).director ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Writer',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).writer ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Actors',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).actors ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Country',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).country ?? '',
            ),
            const SizedBox(height: 20),
            _detailsItem(
              context,
              title: 'Language',
              content: (ModalRoute.of(context)!.settings.arguments as Movie).language ?? '',
            ),
          ],
        ),
      ),
    );
  }

  Text _released(BuildContext context) {
    return Text(
      (ModalRoute.of(context)!.settings.arguments as Movie).released ?? '',
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 12),
    );
  }

  Text _title(BuildContext context) {
    return Text(
      (ModalRoute.of(context)!.settings.arguments as Movie).title ?? '',
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Container _thumbnail(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: MediaQuery.sizeOf(context).height * 0.25,
      width: MediaQuery.sizeOf(context).width,
      child: AspectRatio(
        aspectRatio: 9 / 14,
        child: CachedNetworkImage(
          imageUrl: (ModalRoute.of(context)!.settings.arguments as Movie).posterUrl ?? '',
          imageBuilder: (context, image) => Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: image, fit: BoxFit.cover),
              border: Border.all(color: Theme.of(context).colorScheme.onSurface, width: 3),
            ),
          ),
          progressIndicatorBuilder: (_, url, progress) => DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.onSurface, width: 3),
            ),
            child: const CircularProgressIndicator(),
          ),
          errorWidget: (context, url, error) => Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.onSurface, width: 3),
            ),
            child: const Icon(Icons.image),
          ),
        ),
      ),
    );
  }

  Widget _detailsItem(BuildContext context, {required String title, required String content}) {
    return DetailsItem(
      title: title,
      content: content,
    );
  }
}
