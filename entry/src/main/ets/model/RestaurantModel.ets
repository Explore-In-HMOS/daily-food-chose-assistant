export class Restaurant {
  name: string;
  cuisine?: string;
  rating?: number;
  address?: string;
  latitude?: number;
  longitude?: number;
  distance?: number;

  constructor(
    name: string,
    cuisine?: string,
    rating?: number,
    address?: string,
    latitude?: number,
    longitude?: number,
    distance?: number
  ) {
    this.name = name;
    this.cuisine = cuisine;
    this.rating = rating;
    this.address = address;
    this.latitude = latitude;
    this.longitude = longitude;
    this.distance = distance;
  }
}