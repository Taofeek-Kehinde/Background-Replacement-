import 'package:background_replacement/models/background_option.dart';

const List<BackgroundOption> backgroundOptions = [
  BackgroundOption(
    id: 'transparent',
    name: 'Transparent',
    type: BackgroundType.transparent,
    value: 'transparent',
    thumbnail: 'assets/images/transparent.png',
  ),
  BackgroundOption(
    id: 'white',
    name: 'White',
    type: BackgroundType.color,
    value: '#FFFFFF',
    thumbnail: '',
  ),
  BackgroundOption(
    id: 'black',
    name: 'Black',
    type: BackgroundType.color,
    value: '#000000',
    thumbnail: '',
  ),
  BackgroundOption(
    id: 'gradient',
    name: 'Gradient',
    type: BackgroundType.color,
    value: 'gradient',
    thumbnail: '',
  ),
  BackgroundOption(
    id: 'office',
    name: 'Office',
    type: BackgroundType.image,
    value: 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=400&h=300&fit=crop',
    thumbnail: 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=100&h=75&fit=crop',
  ),
  BackgroundOption(
    id: 'nature',
    name: 'Nature',
    type: BackgroundType.image,
    value: 'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&h=300&fit=crop',
    thumbnail: 'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=100&h=75&fit=crop',
  ),
  BackgroundOption(
    id: 'beach',
    name: 'Beach',
    type: BackgroundType.image,
    value: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400&h=300&fit=crop',
    thumbnail: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=100&h=75&fit=crop',
  ),
  BackgroundOption(
    id: 'urban',
    name: 'Urban',
    type: BackgroundType.image,
    value: 'https://images.unsplash.com/photo-1449824913935-59a10b8d2000?w=400&h=300&fit=crop',
    thumbnail: 'https://images.unsplash.com/photo-1449824913935-59a10b8d2000?w=100&h=75&fit=crop',
  ),
];