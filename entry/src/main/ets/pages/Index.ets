import { hichecker, hidebug } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  private swiperController: SwiperController = new SwiperController();

  addCheckRule() {
    try {
      // Add a rule.
      hichecker.addCheckRule(hichecker.RULE_CAUTION_PRINT_LOG);
      // Add multiple rules.
      // hichecker.addCheckRule(
      //     hichecker.RULE_CAUTION_PRINT_LOG | hichecker.RULE_CAUTION_TRIGGER_CRASH);
    } catch (err) {
      console.error(`code: ${(err as BusinessError).code}, message: ${(err as BusinessError).message}`);
    }
  }

  removeCheckRule() {
    try {
      // Remove a rule.
      hichecker.removeCheckRule(hichecker.RULE_CAUTION_PRINT_LOG);
      // Remove multiple rules.
      // hichecker.removeCheckRule(
      //     hichecker.RULE_CAUTION_PRINT_LOG | hichecker.RULE_CAUTION_TRIGGER_CRASH);
    } catch (err) {
      console.error(`code: ${(err as BusinessError).code}, message: ${(err as BusinessError).message}`);
    }
  }

  containsCheckRule() {
    try {
      // Add a rule.
      hichecker.addCheckRule(hichecker.RULE_THREAD_CHECK_SLOW_PROCESS);

      // Check whether the added rule exists in the collection of added rules.
      hichecker.containsCheckRule(hichecker.RULE_THREAD_CHECK_SLOW_PROCESS); // return true;
      hichecker.containsCheckRule(hichecker.RULE_CAUTION_PRINT_LOG); // return false;
    } catch (err) {
      console.error(`code: ${(err as BusinessError).code}, message: ${(err as BusinessError).message}`);
    }
  }

  getNativeHeapSize() {
    //Size of the memory occupied by the total space held by the process, in bytes.
    let nativeHeapSize: bigint = hidebug.getNativeHeapSize();
    return nativeHeapSize
  }

  nativeHeapAllocatedSize() {
    //Size of the memory occupied by the total allocated space held by the process, in bytes.
    let nativeHeapAllocatedSize: bigint = hidebug.getNativeHeapAllocatedSize();
    return nativeHeapAllocatedSize
  }

  getNativeHeapFreeSize() {
    //Size of the memory occupied by the total free space held by the process, in bytes.
    let nativeHeapFreeSize: bigint = hidebug.getNativeHeapFreeSize();
    return nativeHeapFreeSize
  }

  getPss() {
    //Size of the physical memory actually used by the application process, in KB.
    let pss: bigint = hidebug.getPss();
    return pss

  }

  cpuUsage() {
    let cpuUsage: number = hidebug.getCpuUsage();
    return cpuUsage
  }

  vMMemoryInfo() {
    let vmMemory: hidebug.VMMemoryInfo = hidebug.getAppVMMemoryInfo();
    console.info(`totalHeap = ${vmMemory.totalHeap}, heapUsed = ${vmMemory.heapUsed},` +
      `allArraySize = ${vmMemory.allArraySize}`);
    return vmMemory
  }

  systemMemInfo() {
    let systemMemInfo: hidebug.SystemMemInfo = hidebug.getSystemMemInfo();

    console.info(`totalMem: ${systemMemInfo.totalMem}, freeMem: ${systemMemInfo.freeMem}, ` +
      `availableMem: ${systemMemInfo.availableMem}`);
    return systemMemInfo
  }

  aboutToAppear(): void {
    this.containsCheckRule()
  }

  build() {
    Swiper(this.swiperController) {

      Text(`Heap Size : ${this.getNativeHeapSize()} bytes`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)


      Text(`Heap Allocated Size : ${this.nativeHeapAllocatedSize()} bytes`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)
      Text(`Native Heap Free Size : ${this.getNativeHeapFreeSize()} bytes`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)
      Text(`physical Memory : ${this.getPss()} bigint`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)

      Text(`Cpu Usage : ${this.cpuUsage()} percentage`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)

      Text(`VM Memory Info total:${this.vMMemoryInfo().totalHeap} , System Heap Used: ${this.vMMemoryInfo()
        .heapUsed} , All Array Size : ${this.vMMemoryInfo().allArraySize}`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)

      Text(`System Memory Info total:${this.systemMemInfo().totalMem} , System Memory free: ${this.systemMemInfo()
        .freeMem} , System Memory Available : ${this.systemMemInfo().availableMem}`)
        .width('90%')
        .height(160)
        .backgroundColor(0xAFEEEE)
        .textAlign(TextAlign.Center)
        .fontSize(15)


    }
    .height('100%')
    .width('100%')
  }
}