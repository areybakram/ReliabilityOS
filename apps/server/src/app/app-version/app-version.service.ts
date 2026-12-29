import { Inject, Injectable } from '@nestjs/common';

import { APP_CLOCK, type Clock } from '../../platform/clock/clock';
import { APP_CONFIG, type AppConfig } from '../../platform/config/config';
import { type AppVersionPolicy, type AppVersionQuery, Platform } from './app-version.dto';

@Injectable()
export class AppVersionService {
  constructor(
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    @Inject(APP_CLOCK) private readonly clock: Clock,
  ) {}

  getPolicy(query: AppVersionQuery): AppVersionPolicy {
    const isAndroid = query.platform === Platform.Android;
    const platformPolicy = isAndroid ? this.config.appVersion.android : this.config.appVersion.ios;

    return {
      serverNow: this.clock.now().toISOString(),
      platform: query.platform,
      minimumVersion: platformPolicy.minimumVersion,
      minimumBuild: platformPolicy.minimumBuild,
      ...(this.config.appVersion.recommendedVersion === null
        ? {}
        : { recommendedVersion: this.config.appVersion.recommendedVersion }),
      updateUrl: isAndroid
        ? this.config.appVersion.updateUrl.android
        : this.config.appVersion.updateUrl.ios,
      webConsoleUrl: this.config.appVersion.webConsoleUrl,
    };
  }
}
