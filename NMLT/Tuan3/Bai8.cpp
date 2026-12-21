#include <stdio.h>
main()
{
	int songay,thang,nam,nhuan;
	printf("Nhap thang: ");
	scanf("%d",&thang);
	printf("Nhap nam: ");
	scanf("%d",&nam);
	nhuan = nam%4;
	switch (thang)
	{
	case 1:case 3:case 5:case 7:case 8:case 10:
	case 12: songay = 31; break;
	case 4:case 6:case 9:case 11: songay = 30; break;
	case 2: switch (nhuan) {
		case 0: songay = 29; break;
		default: songay = 28;
	}}
	printf("Thang %d co %d ngay.",thang,songay);
}
