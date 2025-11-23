import { LocationService } from '../utils/LocationUtils';
import { mapCommon } from '@kit.MapKit';
import { MapUtils } from '../utils/MapUtils';
import { Restaurant } from '../model/RestaurantModel';
import Logger from '../utils/Logger';

@ObservedV2
export default class IndexViewModel {

  private cntx :Context

  @Trace infoList: (string | Resource) [] = [];
  @Trace selectedPlace: string = 'Finding food options...'
  @Trace currentPlace: string = ''
  @Trace currentLocation: mapCommon.LatLng = {
  latitude: 38.447967,
  longitude: 27.179380
};
  @Trace restaurants: Restaurant[] = [
    new Restaurant('Pasta Paradise', 'Italian', 4),
    new Restaurant('Dragon Palace', 'Chinese', 5),
    new Restaurant('Burger Barn', 'American', 3),
    new Restaurant('Sushi Sensation', 'Japanese', 4),
    new Restaurant('Taco Temple', 'Mexican', 4),
    new Restaurant('Curry House', 'Indian', 5),
    new Restaurant('Steak Supreme', 'Steakhouse', 4),
    new Restaurant('Green Garden', 'Vegetarian', 4)
  ];

  constructor(cntx :Context) {
    this.cntx = cntx
  }

  public async fetchData() {

    this.selectedPlace = 'Finding food options...'
    this.currentPlace = ''
    await this.fetchCurrentLocation()
    await this.getMyPlace(this.currentLocation.latitude, this.currentLocation.longitude)
    await this.loadRestaurants(this.currentLocation.latitude, this.currentLocation.longitude)
    this.selectedPlace = await this.generateRecommendation()
    Logger.info(':::::::' + this.selectedPlace)
  }

  async loadRestaurants(lat: number, lng: number) {
    try {
      this.restaurants = await MapUtils.getInstance().getNearbyRestaurants(
        lat,
        lng
      );
    } catch (error) {
      // Proper error handling for ArkTS
      Logger.error('Error loading restaurants:', error);
    } finally {
    }
  }

  async getMyPlace(lat: number, lng: number) {
    try {
        const tempPlace = await MapUtils.getInstance().getMyPlace(
        lat,
        lng
      );

      if (tempPlace ) {
        this.currentPlace = tempPlace
      }
    } catch (error) {
      // Proper error handling for ArkTS
      Logger.error('Error loading myplace:', error);
    } finally {
    }
  }

  generateRecommendation(): string {
    if (this.restaurants.length === 0) {
      throw new Error('Restaurant list is empty.');
    }
    const ms: number = Date.now();
    const index: number = ms % this.restaurants.length;
    return `How about trying ${this.restaurants[index].name} ${this.restaurants[index].rating}km ?`
  }

  public async fetchCurrentLocation() {
    this.currentLocation = await LocationService.getCurrentLocationSafe(this.cntx)
  }

  public resetChoses() {
      this.restaurants = []
  }
}