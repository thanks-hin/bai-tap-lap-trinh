#include <stdio.h>

void fibo (int n);
int ngayHopLe(int ngay, int thang, int nam);

int main()
{
	int luachon;
	printf("1 - Fibonacci sequence\n");
	printf("2 - Check a date\n");
	printf("3 - Quit\n");
	do
	{
		printf("Choose an operation: ");
		scanf("%d",&luachon);
	}
	while (luachon < 1 || luachon > 3);
	
	switch (luachon)
	{
		case 1:{
			int n;
			do {
				printf("Nhap so nguyen duong N: ");
				scanf("%d",&n);
			}
			while (n <= 0);
			fibo(n);
			break;
		}
		case 2:{
			int ngay,thang,nam;
			printf("Nhap vao ngay,thang,nam: ");
			scanf("%d %d %d",&ngay,&thang,&nam);
			if (ngayHopLe(ngay,thang,nam) == 0)
				printf("Ngay thang nam khong hop le");
			else printf("Ngay thang nam hop le");
			break;
		}
		case 3: return 0;
	}
}

void fibo (int n)
{
	if(n == 1){
      printf("0\n");
    }
    else{
        printf("0 1 ");
        long long fn1 = 1, fn2 = 0, fn;
        for(int i = 2; i < n; i++){
        fn = fn1 + fn2;
        printf("%lld ",fn);
        fn2 = fn1;
        fn1 = fn;
    	}
	}
}

int ngayHopLe(int ngay, int thang, int nam)
{
	if (ngay > 31 || ngay < 1 || thang > 12 || thang < 1)
	{
		return 0;
	}
	else {
		if (ngay == 31) {
			switch (thang)
			{
				case 1: case 3: case 5: case 7: case 8: case 10: case 12:
				return 1;
				case 2: case 4: case 6: case 9: case 11:
				return 0;
			}
		}
		if (ngay <= 30) {
			switch (thang)
			{
				case 2:{
					if (ngay == 29)
					{
						if (nam % 4 == 0 && nam % 100 != 0 || nam % 400 == 0)
							return 1;
						else return 0;
					}
					else if (ngay <= 28)
						return 1;
					return 0;
				}
				default: return 1;
			}
		}
	}
}
