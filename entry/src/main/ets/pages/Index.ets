import { overlay } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { CircleShape, ShapeClip } from '@kit.ArkUI';

@Entry
@Component
struct Index {
  @State isEnabled: boolean = false;
  @State status: string = '';
  @State targetList: string = '';

  private overlayModule: string = 'overlay_feature';
  private targetModule: string = 'entry';

  async aboutToAppear(): Promise<void> {
    try {
      let info = await overlay.getOverlayModuleInfo(this.overlayModule);
      this.isEnabled = (info.state === 1);
      this.status = this.isEnabled ? 'Active theme: overlay' : 'Active theme: base';
      console.info(`[OVL] initial info=${JSON.stringify(info)}`);
    } catch (err) {
      let e: BusinessError = err as BusinessError;
      if (e.code !== undefined) {
        this.status = `init error ${e.code}`;
        console.error(`[OVL] initial info failed code=${e.code} msg=${e.message}`);
      } else {
        this.status = `init error ${e.message}`;
        console.error(`[OVL] initial info failed msg=${e.message}`);
      }
    }
  }

  // Enable or disable the overlay. The theme swap (colors + name + slogan) takes
  // effect after the app restarts, because resources are resolved once at launch.
  async toggleOverlay(): Promise<void> {
    let next: boolean = !this.isEnabled;
    try {
      await overlay.setOverlayEnabled(this.overlayModule, next);
      this.isEnabled = next;
      this.status = next
        ? 'Overlay enabled. Restart to apply.'
        : 'Overlay disabled. Restart to apply.';
      console.info(`[OVL] setOverlayEnabled ${next} ok`);
    } catch (err) {
      let e: BusinessError = err as BusinessError;
      if (e.code !== undefined) {
        this.status = `error ${e.code}`;
        console.error(`[OVL] setOverlayEnabled failed code=${e.code} msg=${e.message}`);
      } else {
        this.status = `error ${e.message}`;
        console.error(`[OVL] setOverlayEnabled failed msg=${e.message}`);
      }
    }
  }

  async listTargets(): Promise<void> {
    try {
      let infos = await overlay.getTargetOverlayModuleInfos(this.targetModule);
      let names: string = infos.map((i) => `${i.moduleName} · ${i.state === 1 ? 'on' : 'off'}`).join('\n');
      this.targetList = infos.length > 0 ? names : 'No overlays target this module';
      console.info(`[OVL] targets: ${JSON.stringify(infos)}`);
    } catch (err) {
      let e: BusinessError = err as BusinessError;
      if (e.code !== undefined) {
        this.targetList = `error ${e.code}`;
        console.error(`[OVL] getTargetOverlayModuleInfos failed code=${e.code} msg=${e.message}`);
      } else {
        this.targetList = `error ${e.message}`;
        console.error(`[OVL] getTargetOverlayModuleInfos failed msg=${e.message}`);
      }
    }
  }

  build() {
    Column() {
      Scroll() {
        Column({ space: 16 }) {
          // --- Brand identity card: the signature element. ---
          // Every visual token here (accent, name, slogan, surface) is an
          // overlay-able resource, so the whole identity swaps as one unit.
          Stack({ alignContent: Alignment.TopStart }) {
            // Surface
            Column()
              .width('100%')
              .height(150)
              .borderRadius(20)
              .backgroundColor($r('app.color.brand_bg'))

            // Content
            Column() {
              // Identity marker: a monogram chip in the brand accent.
              Row() {
                Text($r('app.string.brand_name'))
                  .fontSize(11)
                  .fontWeight(FontWeight.Medium)
                  .fontColor($r('app.color.brand_bg'))
                  .letterSpacing(1)
              }
              .padding({ left: 10, right: 10, top: 4, bottom: 4 })
              .borderRadius(20)
              .backgroundColor($r('app.color.brand_primary'))

              Blank()

              // Wordmark
              Text($r('app.string.brand_name'))
                .fontSize(28)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.brand_primary'))
                .letterSpacing(0.5)

              Text($r('app.string.brand_slogan'))
                .fontSize(12)
                .fontColor($r('app.color.brand_accent'))
                .margin({ top: 2 })
            }
            .width('100%')
            .height(150)
            .padding(18)
            .alignItems(HorizontalAlign.Start)
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .width('86%')

          // --- Status line ---
          Text(this.status)
            .fontSize(11)
            .fontColor($r('app.color.status_text_gray'))
            .textAlign(TextAlign.Center)
            .width('86%')

          // --- Controls ---
          Button(this.isEnabled ? 'Disable overlay' : 'Enable overlay')
            .fontSize(13)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.button_font_white'))
            .backgroundColor($r('app.color.button_bg_dark'))
            .width('86%')
            .height(40)
            .borderRadius(20)
            .onClick(() => { this.toggleOverlay(); })

          Button('Inspect overlays')
            .fontSize(12)
            .fontColor($r('app.color.status_text_gray'))
            .backgroundColor($r('app.color.button_bg_transparent'))
            .width('86%')
            .height(32)
            .onClick(() => { this.listTargets(); })

          if (this.targetList.length > 0) {
            Text(this.targetList)
              .fontSize(10)
              .fontColor($r('app.color.target_list_text'))
              .textAlign(TextAlign.Center)
              .width('86%')
              .margin({ bottom: 8 })
          }
        }
        .width('100%')
        .padding({ top: 20, bottom: 20 })
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      }
      .scrollBar(BarState.Off)
      .edgeEffect(EdgeEffect.Spring)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.page_background'))
  }
}