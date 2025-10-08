import { site } from '@kit.MapKit';
import { Restaurant } from '../model/RestaurantModel';

export class MapUtils {
  private static instance: MapUtils | null = null;
  private constructor() {}

  public static getInstance(): MapUtils {
    if (!MapUtils.instance) {
      MapUtils.instance = new MapUtils();
    }
    return MapUtils.instance;
  }

   async nearbyRestaurants(
    latitude: number,
    longitude: number
  ): Promise<site.NearbySearchResult> {
    const nearbySearchParams: site.NearbySearchParams = {
      location: { latitude, longitude },
      radius: 1500, // meters
      pageSize: 20, // results per page
      pageIndex: 1, // first page
      language: 'en',
      poiTypes: ['restaurant']
    };
    return site.nearbySearch(nearbySearchParams);
  }

  async myPlace(
    latitude: number,
    longitude: number
  ): Promise<site.NearbySearchResult> {
    const nearbySearchParams: site.NearbySearchParams = {
      location: { latitude, longitude },
      radius: 1500, // meters
      pageSize: 1, // results per page
      pageIndex: 1, // first page
      language: 'en',
      poiTypes: ['restaurant']
    };
    return site.nearbySearch(nearbySearchParams);
  }

  async getNearbyRestaurants(
    latitude: number,
    longitude: number
  ): Promise<Restaurant[]> {
    try {
      const result: site.NearbySearchResult = await this.nearbyRestaurants(latitude, longitude);

      if (result && result.sites) {
        return result.sites.map(site => this.convertToRestaurant(site));
      }

      return [];
    } catch (error) {
      // Properly handle the error by creating an Error object
      if (error instanceof Error) {
        console.error('Error fetching restaurants:', error.message);
        throw new Error(`Failed to fetch restaurants: ${error.message}`);
      } else if (typeof error === 'string') {
        console.error('Error fetching restaurants:', error);
        throw new Error(`Failed to fetch restaurants: ${error}`);
      } else {
        console.error('Unknown error fetching restaurants:', JSON.stringify(error));
        throw new Error('Failed to fetch restaurants: Unknown error occurred');
      }
    }
  }

  async getMyPlace(
    latitude: number,
    longitude: number
  ): Promise<string| undefined> {
    try {
      const result: site.NearbySearchResult = await this.myPlace(latitude, longitude);

      if (result && result.sites && result.sites.length >= 1 ) {
        const site = result.sites.pop()

        if (site && site.addressComponent && site.addressComponent.city) {
          return site.addressComponent.city.cityName
        }
        return ''
      }

      return ''
    } catch (error) {
      // Properly handle the error by creating an Error object
      if (error instanceof Error) {
        console.error('Error fetching restaurants:', error.message);
        throw new Error(`Failed to fetch restaurants: ${error.message}`);
      } else if (typeof error === 'string') {
        console.error('Error fetching restaurants:', error);
        throw new Error(`Failed to fetch restaurants: ${error}`);
      } else {
        console.error('Unknown error fetching restaurants:', JSON.stringify(error));
        throw new Error('Failed to fetch restaurants: Unknown error occurred');
      }
    }
  }


  private convertToRestaurant(site: site.Site): Restaurant {
    return new Restaurant(
      site.name || 'Unknown Restaurant',
      site.formatAddress,
      site.distance
    );
  }
}