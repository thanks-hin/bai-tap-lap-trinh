#include <stdio.h>
main()
{
	int i,n,tong = 9,gi_do;
	printf("Input the number of terms: ");
	scanf("%d",&n);
	for (i = 1; i <= n; i++)
	{
		tong = tong*10+9;
		gi_do = gi_do + tong;

	}
	printf("Sum of the series: %d",gi_do);
}
