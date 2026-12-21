#include <stdio.h>
int main()
{
	int songay,thang,nam;
	printf("Nhap thang: ");
	scanf("%d",&thang);
	printf("Nhap nam: ");
	scanf("%d",&nam);
	
	if (thang <= 12 && thang > 0)
		{if (thang != 2)
			{switch (thang)
			{
			case 1:case 3:case 5:case 7:case 8:case 10:
			case 12: songay = 31; break;
			case 4:case 6:case 9:case 11: songay = 30; break;
			}
			printf("Thang %d nam %d co %d ngay.",thang,nam,songay);}
		else if (thang == 2)
			{if (nam%4 == 0) //TH nam chia het cho 4
				if (nam%100 != 0 || nam%400 == 0) //TH nam nhuan
				{songay = 29;
				printf("Thang %d nam %d co %d ngay.",thang,nam,songay);}
				else //TH nam 0 nhuan
				{songay = 28;
				printf("Thang %d nam %d co %d ngay.",thang,nam,songay);}
			else if (nam%4 != 0) //TH nam 0 nhuan
				{songay = 28;
				printf("Thang %d nam %d co %d ngay.",thang,nam,songay);}}}
	else
		printf("Nhap sai.");
}

