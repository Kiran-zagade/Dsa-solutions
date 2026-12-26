class Solution {
    public int mySqrt(int x) {
        int left=1;
        int right=x;
        int answer=0;
        while(left<=right){
            int mid=left+(right-left)/2;
             long square=(long)mid*mid;

             if(square==x){
                return mid;
             }else if(square <x){
                left=mid+1;
                answer=mid;
             }else{
                right=mid-1;
             }
             

        }return answer;

       
}
}