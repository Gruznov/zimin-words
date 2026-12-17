import ZiminF37.Lower.Merge02

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span0773_0776 : coveredStarts anchor 1536 395776 (witness.drop 395776) = true :=
  join 395776 512 1024 range0773 span0774_0776

theorem span0776_0778 : coveredStarts anchor 1024 397312 (witness.drop 397312) = true :=
  join 397312 512 512 range0776 range0777

theorem span0778_0780 : coveredStarts anchor 1024 398336 (witness.drop 398336) = true :=
  join 398336 512 512 range0778 range0779

theorem span0776_0780 : coveredStarts anchor 2048 397312 (witness.drop 397312) = true :=
  join 397312 1024 1024 span0776_0778 span0778_0780

theorem span0773_0780 : coveredStarts anchor 3584 395776 (witness.drop 395776) = true :=
  join 395776 1536 2048 span0773_0776 span0776_0780

theorem span0767_0780 : coveredStarts anchor 6656 392704 (witness.drop 392704) = true :=
  join 392704 3072 3584 span0767_0773 span0773_0780

theorem span0781_0783 : coveredStarts anchor 1024 399872 (witness.drop 399872) = true :=
  join 399872 512 512 range0781 range0782

theorem span0780_0783 : coveredStarts anchor 1536 399360 (witness.drop 399360) = true :=
  join 399360 512 1024 range0780 span0781_0783

theorem span0783_0785 : coveredStarts anchor 1024 400896 (witness.drop 400896) = true :=
  join 400896 512 512 range0783 range0784

theorem span0785_0787 : coveredStarts anchor 1024 401920 (witness.drop 401920) = true :=
  join 401920 512 512 range0785 range0786

theorem span0783_0787 : coveredStarts anchor 2048 400896 (witness.drop 400896) = true :=
  join 400896 1024 1024 span0783_0785 span0785_0787

theorem span0780_0787 : coveredStarts anchor 3584 399360 (witness.drop 399360) = true :=
  join 399360 1536 2048 span0780_0783 span0783_0787

theorem span0788_0790 : coveredStarts anchor 1024 403456 (witness.drop 403456) = true :=
  join 403456 512 512 range0788 range0789

theorem span0787_0790 : coveredStarts anchor 1536 402944 (witness.drop 402944) = true :=
  join 402944 512 1024 range0787 span0788_0790

theorem span0790_0792 : coveredStarts anchor 1024 404480 (witness.drop 404480) = true :=
  join 404480 512 512 range0790 range0791

theorem span0792_0794 : coveredStarts anchor 1024 405504 (witness.drop 405504) = true :=
  join 405504 512 512 range0792 range0793

theorem span0790_0794 : coveredStarts anchor 2048 404480 (witness.drop 404480) = true :=
  join 404480 1024 1024 span0790_0792 span0792_0794

theorem span0787_0794 : coveredStarts anchor 3584 402944 (witness.drop 402944) = true :=
  join 402944 1536 2048 span0787_0790 span0790_0794

theorem span0780_0794 : coveredStarts anchor 7168 399360 (witness.drop 399360) = true :=
  join 399360 3584 3584 span0780_0787 span0787_0794

theorem span0767_0794 : coveredStarts anchor 13824 392704 (witness.drop 392704) = true :=
  join 392704 6656 7168 span0767_0780 span0780_0794

theorem span0741_0794 : coveredStarts anchor 27136 379392 (witness.drop 379392) = true :=
  join 379392 13312 13824 span0741_0767 span0767_0794

theorem span0795_0797 : coveredStarts anchor 1024 407040 (witness.drop 407040) = true :=
  join 407040 512 512 range0795 range0796

theorem span0794_0797 : coveredStarts anchor 1536 406528 (witness.drop 406528) = true :=
  join 406528 512 1024 range0794 span0795_0797

theorem span0798_0800 : coveredStarts anchor 1024 408576 (witness.drop 408576) = true :=
  join 408576 512 512 range0798 range0799

theorem span0797_0800 : coveredStarts anchor 1536 408064 (witness.drop 408064) = true :=
  join 408064 512 1024 range0797 span0798_0800

theorem span0794_0800 : coveredStarts anchor 3072 406528 (witness.drop 406528) = true :=
  join 406528 1536 1536 span0794_0797 span0797_0800

theorem span0801_0803 : coveredStarts anchor 1024 410112 (witness.drop 410112) = true :=
  join 410112 512 512 range0801 range0802

theorem span0800_0803 : coveredStarts anchor 1536 409600 (witness.drop 409600) = true :=
  join 409600 512 1024 range0800 span0801_0803

theorem span0803_0805 : coveredStarts anchor 1024 411136 (witness.drop 411136) = true :=
  join 411136 512 512 range0803 range0804

theorem span0805_0807 : coveredStarts anchor 1024 412160 (witness.drop 412160) = true :=
  join 412160 512 512 range0805 range0806

theorem span0803_0807 : coveredStarts anchor 2048 411136 (witness.drop 411136) = true :=
  join 411136 1024 1024 span0803_0805 span0805_0807

theorem span0800_0807 : coveredStarts anchor 3584 409600 (witness.drop 409600) = true :=
  join 409600 1536 2048 span0800_0803 span0803_0807

theorem span0794_0807 : coveredStarts anchor 6656 406528 (witness.drop 406528) = true :=
  join 406528 3072 3584 span0794_0800 span0800_0807

theorem span0808_0810 : coveredStarts anchor 1024 413696 (witness.drop 413696) = true :=
  join 413696 512 512 range0808 range0809

theorem span0807_0810 : coveredStarts anchor 1536 413184 (witness.drop 413184) = true :=
  join 413184 512 1024 range0807 span0808_0810

theorem span0811_0813 : coveredStarts anchor 1024 415232 (witness.drop 415232) = true :=
  join 415232 512 512 range0811 range0812

theorem span0810_0813 : coveredStarts anchor 1536 414720 (witness.drop 414720) = true :=
  join 414720 512 1024 range0810 span0811_0813

theorem span0807_0813 : coveredStarts anchor 3072 413184 (witness.drop 413184) = true :=
  join 413184 1536 1536 span0807_0810 span0810_0813

theorem span0814_0816 : coveredStarts anchor 1024 416768 (witness.drop 416768) = true :=
  join 416768 512 512 range0814 range0815

theorem span0813_0816 : coveredStarts anchor 1536 416256 (witness.drop 416256) = true :=
  join 416256 512 1024 range0813 span0814_0816

theorem span0816_0818 : coveredStarts anchor 1024 417792 (witness.drop 417792) = true :=
  join 417792 512 512 range0816 range0817

theorem span0818_0820 : coveredStarts anchor 1024 418816 (witness.drop 418816) = true :=
  join 418816 512 512 range0818 range0819

theorem span0816_0820 : coveredStarts anchor 2048 417792 (witness.drop 417792) = true :=
  join 417792 1024 1024 span0816_0818 span0818_0820

theorem span0813_0820 : coveredStarts anchor 3584 416256 (witness.drop 416256) = true :=
  join 416256 1536 2048 span0813_0816 span0816_0820

theorem span0807_0820 : coveredStarts anchor 6656 413184 (witness.drop 413184) = true :=
  join 413184 3072 3584 span0807_0813 span0813_0820

theorem span0794_0820 : coveredStarts anchor 13312 406528 (witness.drop 406528) = true :=
  join 406528 6656 6656 span0794_0807 span0807_0820

theorem span0821_0823 : coveredStarts anchor 1024 420352 (witness.drop 420352) = true :=
  join 420352 512 512 range0821 range0822

theorem span0820_0823 : coveredStarts anchor 1536 419840 (witness.drop 419840) = true :=
  join 419840 512 1024 range0820 span0821_0823

theorem span0824_0826 : coveredStarts anchor 1024 421888 (witness.drop 421888) = true :=
  join 421888 512 512 range0824 range0825

theorem span0823_0826 : coveredStarts anchor 1536 421376 (witness.drop 421376) = true :=
  join 421376 512 1024 range0823 span0824_0826

theorem span0820_0826 : coveredStarts anchor 3072 419840 (witness.drop 419840) = true :=
  join 419840 1536 1536 span0820_0823 span0823_0826

theorem span0827_0829 : coveredStarts anchor 1024 423424 (witness.drop 423424) = true :=
  join 423424 512 512 range0827 range0828

theorem span0826_0829 : coveredStarts anchor 1536 422912 (witness.drop 422912) = true :=
  join 422912 512 1024 range0826 span0827_0829

theorem span0829_0831 : coveredStarts anchor 1024 424448 (witness.drop 424448) = true :=
  join 424448 512 512 range0829 range0830

theorem span0831_0833 : coveredStarts anchor 1024 425472 (witness.drop 425472) = true :=
  join 425472 512 512 range0831 range0832

theorem span0829_0833 : coveredStarts anchor 2048 424448 (witness.drop 424448) = true :=
  join 424448 1024 1024 span0829_0831 span0831_0833

theorem span0826_0833 : coveredStarts anchor 3584 422912 (witness.drop 422912) = true :=
  join 422912 1536 2048 span0826_0829 span0829_0833

theorem span0820_0833 : coveredStarts anchor 6656 419840 (witness.drop 419840) = true :=
  join 419840 3072 3584 span0820_0826 span0826_0833

theorem span0834_0836 : coveredStarts anchor 1024 427008 (witness.drop 427008) = true :=
  join 427008 512 512 range0834 range0835

theorem span0833_0836 : coveredStarts anchor 1536 426496 (witness.drop 426496) = true :=
  join 426496 512 1024 range0833 span0834_0836

theorem span0836_0838 : coveredStarts anchor 1024 428032 (witness.drop 428032) = true :=
  join 428032 512 512 range0836 range0837

theorem span0838_0840 : coveredStarts anchor 1024 429056 (witness.drop 429056) = true :=
  join 429056 512 512 range0838 range0839

theorem span0836_0840 : coveredStarts anchor 2048 428032 (witness.drop 428032) = true :=
  join 428032 1024 1024 span0836_0838 span0838_0840

theorem span0833_0840 : coveredStarts anchor 3584 426496 (witness.drop 426496) = true :=
  join 426496 1536 2048 span0833_0836 span0836_0840

theorem span0841_0843 : coveredStarts anchor 1024 430592 (witness.drop 430592) = true :=
  join 430592 512 512 range0841 range0842

theorem span0840_0843 : coveredStarts anchor 1536 430080 (witness.drop 430080) = true :=
  join 430080 512 1024 range0840 span0841_0843

theorem span0843_0845 : coveredStarts anchor 1024 431616 (witness.drop 431616) = true :=
  join 431616 512 512 range0843 range0844

theorem span0845_0847 : coveredStarts anchor 1024 432640 (witness.drop 432640) = true :=
  join 432640 512 512 range0845 range0846

theorem span0843_0847 : coveredStarts anchor 2048 431616 (witness.drop 431616) = true :=
  join 431616 1024 1024 span0843_0845 span0845_0847

theorem span0840_0847 : coveredStarts anchor 3584 430080 (witness.drop 430080) = true :=
  join 430080 1536 2048 span0840_0843 span0843_0847

theorem span0833_0847 : coveredStarts anchor 7168 426496 (witness.drop 426496) = true :=
  join 426496 3584 3584 span0833_0840 span0840_0847

theorem span0820_0847 : coveredStarts anchor 13824 419840 (witness.drop 419840) = true :=
  join 419840 6656 7168 span0820_0833 span0833_0847

theorem span0794_0847 : coveredStarts anchor 27136 406528 (witness.drop 406528) = true :=
  join 406528 13312 13824 span0794_0820 span0820_0847

theorem span0741_0847 : coveredStarts anchor 54272 379392 (witness.drop 379392) = true :=
  join 379392 27136 27136 span0741_0794 span0794_0847

theorem span0635_0847 : coveredStarts anchor 108544 325120 (witness.drop 325120) = true :=
  join 325120 54272 54272 span0635_0741 span0741_0847

theorem span0423_0847 : coveredStarts anchor 217088 216576 (witness.drop 216576) = true :=
  join 216576 108544 108544 span0423_0635 span0635_0847

theorem span0000_0847 : coveredStarts anchor 433664 0 (witness.drop 0) = true :=
  join 0 216576 217088 span0000_0423 span0423_0847

theorem span0848_0850 : coveredStarts anchor 1024 434176 (witness.drop 434176) = true :=
  join 434176 512 512 range0848 range0849

theorem span0847_0850 : coveredStarts anchor 1536 433664 (witness.drop 433664) = true :=
  join 433664 512 1024 range0847 span0848_0850

theorem span0851_0853 : coveredStarts anchor 1024 435712 (witness.drop 435712) = true :=
  join 435712 512 512 range0851 range0852

theorem span0850_0853 : coveredStarts anchor 1536 435200 (witness.drop 435200) = true :=
  join 435200 512 1024 range0850 span0851_0853

theorem span0847_0853 : coveredStarts anchor 3072 433664 (witness.drop 433664) = true :=
  join 433664 1536 1536 span0847_0850 span0850_0853

theorem span0854_0856 : coveredStarts anchor 1024 437248 (witness.drop 437248) = true :=
  join 437248 512 512 range0854 range0855

theorem span0853_0856 : coveredStarts anchor 1536 436736 (witness.drop 436736) = true :=
  join 436736 512 1024 range0853 span0854_0856

theorem span0856_0858 : coveredStarts anchor 1024 438272 (witness.drop 438272) = true :=
  join 438272 512 512 range0856 range0857

theorem span0858_0860 : coveredStarts anchor 1024 439296 (witness.drop 439296) = true :=
  join 439296 512 512 range0858 range0859

theorem span0856_0860 : coveredStarts anchor 2048 438272 (witness.drop 438272) = true :=
  join 438272 1024 1024 span0856_0858 span0858_0860

theorem span0853_0860 : coveredStarts anchor 3584 436736 (witness.drop 436736) = true :=
  join 436736 1536 2048 span0853_0856 span0856_0860

theorem span0847_0860 : coveredStarts anchor 6656 433664 (witness.drop 433664) = true :=
  join 433664 3072 3584 span0847_0853 span0853_0860

theorem span0861_0863 : coveredStarts anchor 1024 440832 (witness.drop 440832) = true :=
  join 440832 512 512 range0861 range0862

theorem span0860_0863 : coveredStarts anchor 1536 440320 (witness.drop 440320) = true :=
  join 440320 512 1024 range0860 span0861_0863

theorem span0864_0866 : coveredStarts anchor 1024 442368 (witness.drop 442368) = true :=
  join 442368 512 512 range0864 range0865

theorem span0863_0866 : coveredStarts anchor 1536 441856 (witness.drop 441856) = true :=
  join 441856 512 1024 range0863 span0864_0866

theorem span0860_0866 : coveredStarts anchor 3072 440320 (witness.drop 440320) = true :=
  join 440320 1536 1536 span0860_0863 span0863_0866

theorem span0867_0869 : coveredStarts anchor 1024 443904 (witness.drop 443904) = true :=
  join 443904 512 512 range0867 range0868

theorem span0866_0869 : coveredStarts anchor 1536 443392 (witness.drop 443392) = true :=
  join 443392 512 1024 range0866 span0867_0869

theorem span0869_0871 : coveredStarts anchor 1024 444928 (witness.drop 444928) = true :=
  join 444928 512 512 range0869 range0870

theorem span0871_0873 : coveredStarts anchor 1024 445952 (witness.drop 445952) = true :=
  join 445952 512 512 range0871 range0872

theorem span0869_0873 : coveredStarts anchor 2048 444928 (witness.drop 444928) = true :=
  join 444928 1024 1024 span0869_0871 span0871_0873

theorem span0866_0873 : coveredStarts anchor 3584 443392 (witness.drop 443392) = true :=
  join 443392 1536 2048 span0866_0869 span0869_0873

theorem span0860_0873 : coveredStarts anchor 6656 440320 (witness.drop 440320) = true :=
  join 440320 3072 3584 span0860_0866 span0866_0873

theorem span0847_0873 : coveredStarts anchor 13312 433664 (witness.drop 433664) = true :=
  join 433664 6656 6656 span0847_0860 span0860_0873

theorem span0874_0876 : coveredStarts anchor 1024 447488 (witness.drop 447488) = true :=
  join 447488 512 512 range0874 range0875

theorem span0873_0876 : coveredStarts anchor 1536 446976 (witness.drop 446976) = true :=
  join 446976 512 1024 range0873 span0874_0876

theorem span0877_0879 : coveredStarts anchor 1024 449024 (witness.drop 449024) = true :=
  join 449024 512 512 range0877 range0878

theorem span0876_0879 : coveredStarts anchor 1536 448512 (witness.drop 448512) = true :=
  join 448512 512 1024 range0876 span0877_0879

theorem span0873_0879 : coveredStarts anchor 3072 446976 (witness.drop 446976) = true :=
  join 446976 1536 1536 span0873_0876 span0876_0879

theorem span0880_0882 : coveredStarts anchor 1024 450560 (witness.drop 450560) = true :=
  join 450560 512 512 range0880 range0881

theorem span0879_0882 : coveredStarts anchor 1536 450048 (witness.drop 450048) = true :=
  join 450048 512 1024 range0879 span0880_0882

theorem span0882_0884 : coveredStarts anchor 1024 451584 (witness.drop 451584) = true :=
  join 451584 512 512 range0882 range0883

theorem span0884_0886 : coveredStarts anchor 1024 452608 (witness.drop 452608) = true :=
  join 452608 512 512 range0884 range0885

theorem span0882_0886 : coveredStarts anchor 2048 451584 (witness.drop 451584) = true :=
  join 451584 1024 1024 span0882_0884 span0884_0886

theorem span0879_0886 : coveredStarts anchor 3584 450048 (witness.drop 450048) = true :=
  join 450048 1536 2048 span0879_0882 span0882_0886

theorem span0873_0886 : coveredStarts anchor 6656 446976 (witness.drop 446976) = true :=
  join 446976 3072 3584 span0873_0879 span0879_0886

theorem span0887_0889 : coveredStarts anchor 1024 454144 (witness.drop 454144) = true :=
  join 454144 512 512 range0887 range0888

theorem span0886_0889 : coveredStarts anchor 1536 453632 (witness.drop 453632) = true :=
  join 453632 512 1024 range0886 span0887_0889

theorem span0889_0891 : coveredStarts anchor 1024 455168 (witness.drop 455168) = true :=
  join 455168 512 512 range0889 range0890

theorem span0891_0893 : coveredStarts anchor 1024 456192 (witness.drop 456192) = true :=
  join 456192 512 512 range0891 range0892

theorem span0889_0893 : coveredStarts anchor 2048 455168 (witness.drop 455168) = true :=
  join 455168 1024 1024 span0889_0891 span0891_0893

theorem span0886_0893 : coveredStarts anchor 3584 453632 (witness.drop 453632) = true :=
  join 453632 1536 2048 span0886_0889 span0889_0893

theorem span0894_0896 : coveredStarts anchor 1024 457728 (witness.drop 457728) = true :=
  join 457728 512 512 range0894 range0895

theorem span0893_0896 : coveredStarts anchor 1536 457216 (witness.drop 457216) = true :=
  join 457216 512 1024 range0893 span0894_0896

theorem span0896_0898 : coveredStarts anchor 1024 458752 (witness.drop 458752) = true :=
  join 458752 512 512 range0896 range0897

theorem span0898_0900 : coveredStarts anchor 1024 459776 (witness.drop 459776) = true :=
  join 459776 512 512 range0898 range0899

theorem span0896_0900 : coveredStarts anchor 2048 458752 (witness.drop 458752) = true :=
  join 458752 1024 1024 span0896_0898 span0898_0900

theorem span0893_0900 : coveredStarts anchor 3584 457216 (witness.drop 457216) = true :=
  join 457216 1536 2048 span0893_0896 span0896_0900

theorem span0886_0900 : coveredStarts anchor 7168 453632 (witness.drop 453632) = true :=
  join 453632 3584 3584 span0886_0893 span0893_0900

theorem span0873_0900 : coveredStarts anchor 13824 446976 (witness.drop 446976) = true :=
  join 446976 6656 7168 span0873_0886 span0886_0900

theorem span0847_0900 : coveredStarts anchor 27136 433664 (witness.drop 433664) = true :=
  join 433664 13312 13824 span0847_0873 span0873_0900

theorem span0901_0903 : coveredStarts anchor 1024 461312 (witness.drop 461312) = true :=
  join 461312 512 512 range0901 range0902

theorem span0900_0903 : coveredStarts anchor 1536 460800 (witness.drop 460800) = true :=
  join 460800 512 1024 range0900 span0901_0903

theorem span0904_0906 : coveredStarts anchor 1024 462848 (witness.drop 462848) = true :=
  join 462848 512 512 range0904 range0905

theorem span0903_0906 : coveredStarts anchor 1536 462336 (witness.drop 462336) = true :=
  join 462336 512 1024 range0903 span0904_0906

theorem span0900_0906 : coveredStarts anchor 3072 460800 (witness.drop 460800) = true :=
  join 460800 1536 1536 span0900_0903 span0903_0906

theorem span0907_0909 : coveredStarts anchor 1024 464384 (witness.drop 464384) = true :=
  join 464384 512 512 range0907 range0908

theorem span0906_0909 : coveredStarts anchor 1536 463872 (witness.drop 463872) = true :=
  join 463872 512 1024 range0906 span0907_0909

theorem span0909_0911 : coveredStarts anchor 1024 465408 (witness.drop 465408) = true :=
  join 465408 512 512 range0909 range0910

theorem span0911_0913 : coveredStarts anchor 1024 466432 (witness.drop 466432) = true :=
  join 466432 512 512 range0911 range0912

theorem span0909_0913 : coveredStarts anchor 2048 465408 (witness.drop 465408) = true :=
  join 465408 1024 1024 span0909_0911 span0911_0913

theorem span0906_0913 : coveredStarts anchor 3584 463872 (witness.drop 463872) = true :=
  join 463872 1536 2048 span0906_0909 span0909_0913

theorem span0900_0913 : coveredStarts anchor 6656 460800 (witness.drop 460800) = true :=
  join 460800 3072 3584 span0900_0906 span0906_0913

theorem span0914_0916 : coveredStarts anchor 1024 467968 (witness.drop 467968) = true :=
  join 467968 512 512 range0914 range0915

theorem span0913_0916 : coveredStarts anchor 1536 467456 (witness.drop 467456) = true :=
  join 467456 512 1024 range0913 span0914_0916

theorem span0917_0919 : coveredStarts anchor 1024 469504 (witness.drop 469504) = true :=
  join 469504 512 512 range0917 range0918

theorem span0916_0919 : coveredStarts anchor 1536 468992 (witness.drop 468992) = true :=
  join 468992 512 1024 range0916 span0917_0919

theorem span0913_0919 : coveredStarts anchor 3072 467456 (witness.drop 467456) = true :=
  join 467456 1536 1536 span0913_0916 span0916_0919

theorem span0920_0922 : coveredStarts anchor 1024 471040 (witness.drop 471040) = true :=
  join 471040 512 512 range0920 range0921

theorem span0919_0922 : coveredStarts anchor 1536 470528 (witness.drop 470528) = true :=
  join 470528 512 1024 range0919 span0920_0922

theorem span0922_0924 : coveredStarts anchor 1024 472064 (witness.drop 472064) = true :=
  join 472064 512 512 range0922 range0923

theorem span0924_0926 : coveredStarts anchor 1024 473088 (witness.drop 473088) = true :=
  join 473088 512 512 range0924 range0925

theorem span0922_0926 : coveredStarts anchor 2048 472064 (witness.drop 472064) = true :=
  join 472064 1024 1024 span0922_0924 span0924_0926

theorem span0919_0926 : coveredStarts anchor 3584 470528 (witness.drop 470528) = true :=
  join 470528 1536 2048 span0919_0922 span0922_0926

theorem span0913_0926 : coveredStarts anchor 6656 467456 (witness.drop 467456) = true :=
  join 467456 3072 3584 span0913_0919 span0919_0926

theorem span0900_0926 : coveredStarts anchor 13312 460800 (witness.drop 460800) = true :=
  join 460800 6656 6656 span0900_0913 span0913_0926

theorem span0927_0929 : coveredStarts anchor 1024 474624 (witness.drop 474624) = true :=
  join 474624 512 512 range0927 range0928

theorem span0926_0929 : coveredStarts anchor 1536 474112 (witness.drop 474112) = true :=
  join 474112 512 1024 range0926 span0927_0929

theorem span0930_0932 : coveredStarts anchor 1024 476160 (witness.drop 476160) = true :=
  join 476160 512 512 range0930 range0931

theorem span0929_0932 : coveredStarts anchor 1536 475648 (witness.drop 475648) = true :=
  join 475648 512 1024 range0929 span0930_0932

theorem span0926_0932 : coveredStarts anchor 3072 474112 (witness.drop 474112) = true :=
  join 474112 1536 1536 span0926_0929 span0929_0932

theorem span0933_0935 : coveredStarts anchor 1024 477696 (witness.drop 477696) = true :=
  join 477696 512 512 range0933 range0934

theorem span0932_0935 : coveredStarts anchor 1536 477184 (witness.drop 477184) = true :=
  join 477184 512 1024 range0932 span0933_0935

theorem span0935_0937 : coveredStarts anchor 1024 478720 (witness.drop 478720) = true :=
  join 478720 512 512 range0935 range0936

theorem span0937_0939 : coveredStarts anchor 1024 479744 (witness.drop 479744) = true :=
  join 479744 512 512 range0937 range0938

theorem span0935_0939 : coveredStarts anchor 2048 478720 (witness.drop 478720) = true :=
  join 478720 1024 1024 span0935_0937 span0937_0939

theorem span0932_0939 : coveredStarts anchor 3584 477184 (witness.drop 477184) = true :=
  join 477184 1536 2048 span0932_0935 span0935_0939

theorem span0926_0939 : coveredStarts anchor 6656 474112 (witness.drop 474112) = true :=
  join 474112 3072 3584 span0926_0932 span0932_0939

theorem span0940_0942 : coveredStarts anchor 1024 481280 (witness.drop 481280) = true :=
  join 481280 512 512 range0940 range0941

theorem span0939_0942 : coveredStarts anchor 1536 480768 (witness.drop 480768) = true :=
  join 480768 512 1024 range0939 span0940_0942

theorem span0942_0944 : coveredStarts anchor 1024 482304 (witness.drop 482304) = true :=
  join 482304 512 512 range0942 range0943

theorem span0944_0946 : coveredStarts anchor 1024 483328 (witness.drop 483328) = true :=
  join 483328 512 512 range0944 range0945

theorem span0942_0946 : coveredStarts anchor 2048 482304 (witness.drop 482304) = true :=
  join 482304 1024 1024 span0942_0944 span0944_0946

theorem span0939_0946 : coveredStarts anchor 3584 480768 (witness.drop 480768) = true :=
  join 480768 1536 2048 span0939_0942 span0942_0946

theorem span0947_0949 : coveredStarts anchor 1024 484864 (witness.drop 484864) = true :=
  join 484864 512 512 range0947 range0948

theorem span0946_0949 : coveredStarts anchor 1536 484352 (witness.drop 484352) = true :=
  join 484352 512 1024 range0946 span0947_0949

theorem span0949_0951 : coveredStarts anchor 1024 485888 (witness.drop 485888) = true :=
  join 485888 512 512 range0949 range0950

theorem span0951_0953 : coveredStarts anchor 1024 486912 (witness.drop 486912) = true :=
  join 486912 512 512 range0951 range0952

theorem span0949_0953 : coveredStarts anchor 2048 485888 (witness.drop 485888) = true :=
  join 485888 1024 1024 span0949_0951 span0951_0953

theorem span0946_0953 : coveredStarts anchor 3584 484352 (witness.drop 484352) = true :=
  join 484352 1536 2048 span0946_0949 span0949_0953

theorem span0939_0953 : coveredStarts anchor 7168 480768 (witness.drop 480768) = true :=
  join 480768 3584 3584 span0939_0946 span0946_0953

theorem span0926_0953 : coveredStarts anchor 13824 474112 (witness.drop 474112) = true :=
  join 474112 6656 7168 span0926_0939 span0939_0953

theorem span0900_0953 : coveredStarts anchor 27136 460800 (witness.drop 460800) = true :=
  join 460800 13312 13824 span0900_0926 span0926_0953

theorem span0847_0953 : coveredStarts anchor 54272 433664 (witness.drop 433664) = true :=
  join 433664 27136 27136 span0847_0900 span0900_0953

theorem span0954_0956 : coveredStarts anchor 1024 488448 (witness.drop 488448) = true :=
  join 488448 512 512 range0954 range0955

theorem span0953_0956 : coveredStarts anchor 1536 487936 (witness.drop 487936) = true :=
  join 487936 512 1024 range0953 span0954_0956

theorem span0957_0959 : coveredStarts anchor 1024 489984 (witness.drop 489984) = true :=
  join 489984 512 512 range0957 range0958

theorem span0956_0959 : coveredStarts anchor 1536 489472 (witness.drop 489472) = true :=
  join 489472 512 1024 range0956 span0957_0959

theorem span0953_0959 : coveredStarts anchor 3072 487936 (witness.drop 487936) = true :=
  join 487936 1536 1536 span0953_0956 span0956_0959

theorem span0960_0962 : coveredStarts anchor 1024 491520 (witness.drop 491520) = true :=
  join 491520 512 512 range0960 range0961

theorem span0959_0962 : coveredStarts anchor 1536 491008 (witness.drop 491008) = true :=
  join 491008 512 1024 range0959 span0960_0962

theorem span0962_0964 : coveredStarts anchor 1024 492544 (witness.drop 492544) = true :=
  join 492544 512 512 range0962 range0963

theorem span0964_0966 : coveredStarts anchor 1024 493568 (witness.drop 493568) = true :=
  join 493568 512 512 range0964 range0965

theorem span0962_0966 : coveredStarts anchor 2048 492544 (witness.drop 492544) = true :=
  join 492544 1024 1024 span0962_0964 span0964_0966

theorem span0959_0966 : coveredStarts anchor 3584 491008 (witness.drop 491008) = true :=
  join 491008 1536 2048 span0959_0962 span0962_0966

theorem span0953_0966 : coveredStarts anchor 6656 487936 (witness.drop 487936) = true :=
  join 487936 3072 3584 span0953_0959 span0959_0966

theorem span0967_0969 : coveredStarts anchor 1024 495104 (witness.drop 495104) = true :=
  join 495104 512 512 range0967 range0968

theorem span0966_0969 : coveredStarts anchor 1536 494592 (witness.drop 494592) = true :=
  join 494592 512 1024 range0966 span0967_0969

theorem span0970_0972 : coveredStarts anchor 1024 496640 (witness.drop 496640) = true :=
  join 496640 512 512 range0970 range0971

theorem span0969_0972 : coveredStarts anchor 1536 496128 (witness.drop 496128) = true :=
  join 496128 512 1024 range0969 span0970_0972

theorem span0966_0972 : coveredStarts anchor 3072 494592 (witness.drop 494592) = true :=
  join 494592 1536 1536 span0966_0969 span0969_0972

theorem span0973_0975 : coveredStarts anchor 1024 498176 (witness.drop 498176) = true :=
  join 498176 512 512 range0973 range0974

theorem span0972_0975 : coveredStarts anchor 1536 497664 (witness.drop 497664) = true :=
  join 497664 512 1024 range0972 span0973_0975

theorem span0975_0977 : coveredStarts anchor 1024 499200 (witness.drop 499200) = true :=
  join 499200 512 512 range0975 range0976

theorem span0977_0979 : coveredStarts anchor 1024 500224 (witness.drop 500224) = true :=
  join 500224 512 512 range0977 range0978

theorem span0975_0979 : coveredStarts anchor 2048 499200 (witness.drop 499200) = true :=
  join 499200 1024 1024 span0975_0977 span0977_0979

theorem span0972_0979 : coveredStarts anchor 3584 497664 (witness.drop 497664) = true :=
  join 497664 1536 2048 span0972_0975 span0975_0979

theorem span0966_0979 : coveredStarts anchor 6656 494592 (witness.drop 494592) = true :=
  join 494592 3072 3584 span0966_0972 span0972_0979

theorem span0953_0979 : coveredStarts anchor 13312 487936 (witness.drop 487936) = true :=
  join 487936 6656 6656 span0953_0966 span0966_0979

theorem span0980_0982 : coveredStarts anchor 1024 501760 (witness.drop 501760) = true :=
  join 501760 512 512 range0980 range0981

theorem span0979_0982 : coveredStarts anchor 1536 501248 (witness.drop 501248) = true :=
  join 501248 512 1024 range0979 span0980_0982

theorem span0983_0985 : coveredStarts anchor 1024 503296 (witness.drop 503296) = true :=
  join 503296 512 512 range0983 range0984

theorem span0982_0985 : coveredStarts anchor 1536 502784 (witness.drop 502784) = true :=
  join 502784 512 1024 range0982 span0983_0985

theorem span0979_0985 : coveredStarts anchor 3072 501248 (witness.drop 501248) = true :=
  join 501248 1536 1536 span0979_0982 span0982_0985

theorem span0986_0988 : coveredStarts anchor 1024 504832 (witness.drop 504832) = true :=
  join 504832 512 512 range0986 range0987

theorem span0985_0988 : coveredStarts anchor 1536 504320 (witness.drop 504320) = true :=
  join 504320 512 1024 range0985 span0986_0988

theorem span0988_0990 : coveredStarts anchor 1024 505856 (witness.drop 505856) = true :=
  join 505856 512 512 range0988 range0989

theorem span0990_0992 : coveredStarts anchor 1024 506880 (witness.drop 506880) = true :=
  join 506880 512 512 range0990 range0991

theorem span0988_0992 : coveredStarts anchor 2048 505856 (witness.drop 505856) = true :=
  join 505856 1024 1024 span0988_0990 span0990_0992

theorem span0985_0992 : coveredStarts anchor 3584 504320 (witness.drop 504320) = true :=
  join 504320 1536 2048 span0985_0988 span0988_0992

theorem span0979_0992 : coveredStarts anchor 6656 501248 (witness.drop 501248) = true :=
  join 501248 3072 3584 span0979_0985 span0985_0992

theorem span0993_0995 : coveredStarts anchor 1024 508416 (witness.drop 508416) = true :=
  join 508416 512 512 range0993 range0994

theorem span0992_0995 : coveredStarts anchor 1536 507904 (witness.drop 507904) = true :=
  join 507904 512 1024 range0992 span0993_0995

theorem span0995_0997 : coveredStarts anchor 1024 509440 (witness.drop 509440) = true :=
  join 509440 512 512 range0995 range0996

theorem span0997_0999 : coveredStarts anchor 1024 510464 (witness.drop 510464) = true :=
  join 510464 512 512 range0997 range0998

theorem span0995_0999 : coveredStarts anchor 2048 509440 (witness.drop 509440) = true :=
  join 509440 1024 1024 span0995_0997 span0997_0999

theorem span0992_0999 : coveredStarts anchor 3584 507904 (witness.drop 507904) = true :=
  join 507904 1536 2048 span0992_0995 span0995_0999

theorem span1000_1002 : coveredStarts anchor 1024 512000 (witness.drop 512000) = true :=
  join 512000 512 512 range1000 range1001

theorem span0999_1002 : coveredStarts anchor 1536 511488 (witness.drop 511488) = true :=
  join 511488 512 1024 range0999 span1000_1002

theorem span1002_1004 : coveredStarts anchor 1024 513024 (witness.drop 513024) = true :=
  join 513024 512 512 range1002 range1003

theorem span1004_1006 : coveredStarts anchor 1024 514048 (witness.drop 514048) = true :=
  join 514048 512 512 range1004 range1005

theorem span1002_1006 : coveredStarts anchor 2048 513024 (witness.drop 513024) = true :=
  join 513024 1024 1024 span1002_1004 span1004_1006

theorem span0999_1006 : coveredStarts anchor 3584 511488 (witness.drop 511488) = true :=
  join 511488 1536 2048 span0999_1002 span1002_1006

theorem span0992_1006 : coveredStarts anchor 7168 507904 (witness.drop 507904) = true :=
  join 507904 3584 3584 span0992_0999 span0999_1006

theorem span0979_1006 : coveredStarts anchor 13824 501248 (witness.drop 501248) = true :=
  join 501248 6656 7168 span0979_0992 span0992_1006

theorem span0953_1006 : coveredStarts anchor 27136 487936 (witness.drop 487936) = true :=
  join 487936 13312 13824 span0953_0979 span0979_1006

theorem span1007_1009 : coveredStarts anchor 1024 515584 (witness.drop 515584) = true :=
  join 515584 512 512 range1007 range1008

theorem span1006_1009 : coveredStarts anchor 1536 515072 (witness.drop 515072) = true :=
  join 515072 512 1024 range1006 span1007_1009

theorem span1010_1012 : coveredStarts anchor 1024 517120 (witness.drop 517120) = true :=
  join 517120 512 512 range1010 range1011

theorem span1009_1012 : coveredStarts anchor 1536 516608 (witness.drop 516608) = true :=
  join 516608 512 1024 range1009 span1010_1012

theorem span1006_1012 : coveredStarts anchor 3072 515072 (witness.drop 515072) = true :=
  join 515072 1536 1536 span1006_1009 span1009_1012

theorem span1013_1015 : coveredStarts anchor 1024 518656 (witness.drop 518656) = true :=
  join 518656 512 512 range1013 range1014

theorem span1012_1015 : coveredStarts anchor 1536 518144 (witness.drop 518144) = true :=
  join 518144 512 1024 range1012 span1013_1015

theorem span1015_1017 : coveredStarts anchor 1024 519680 (witness.drop 519680) = true :=
  join 519680 512 512 range1015 range1016

theorem span1017_1019 : coveredStarts anchor 1024 520704 (witness.drop 520704) = true :=
  join 520704 512 512 range1017 range1018

theorem span1015_1019 : coveredStarts anchor 2048 519680 (witness.drop 519680) = true :=
  join 519680 1024 1024 span1015_1017 span1017_1019

theorem span1012_1019 : coveredStarts anchor 3584 518144 (witness.drop 518144) = true :=
  join 518144 1536 2048 span1012_1015 span1015_1019

theorem span1006_1019 : coveredStarts anchor 6656 515072 (witness.drop 515072) = true :=
  join 515072 3072 3584 span1006_1012 span1012_1019

theorem span1020_1022 : coveredStarts anchor 1024 522240 (witness.drop 522240) = true :=
  join 522240 512 512 range1020 range1021

theorem span1019_1022 : coveredStarts anchor 1536 521728 (witness.drop 521728) = true :=
  join 521728 512 1024 range1019 span1020_1022

theorem span1023_1025 : coveredStarts anchor 1024 523776 (witness.drop 523776) = true :=
  join 523776 512 512 range1023 range1024

theorem span1022_1025 : coveredStarts anchor 1536 523264 (witness.drop 523264) = true :=
  join 523264 512 1024 range1022 span1023_1025

theorem span1019_1025 : coveredStarts anchor 3072 521728 (witness.drop 521728) = true :=
  join 521728 1536 1536 span1019_1022 span1022_1025

theorem span1026_1028 : coveredStarts anchor 1024 525312 (witness.drop 525312) = true :=
  join 525312 512 512 range1026 range1027

theorem span1025_1028 : coveredStarts anchor 1536 524800 (witness.drop 524800) = true :=
  join 524800 512 1024 range1025 span1026_1028

theorem span1028_1030 : coveredStarts anchor 1024 526336 (witness.drop 526336) = true :=
  join 526336 512 512 range1028 range1029

theorem span1030_1032 : coveredStarts anchor 1024 527360 (witness.drop 527360) = true :=
  join 527360 512 512 range1030 range1031

theorem span1028_1032 : coveredStarts anchor 2048 526336 (witness.drop 526336) = true :=
  join 526336 1024 1024 span1028_1030 span1030_1032

end ZiminF37.Lower
