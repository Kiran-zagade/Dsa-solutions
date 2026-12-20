class Solution {
    public double findMaxAverage(int[] nums, int k) {
        int windosum=0;
        for (int i=0;i<k;i++){
            windosum +=nums[i];
        }
         int maxsum=windosum;
         for(int i=k;i<nums.length;i++){
            windosum=windosum-nums[i-k]+nums[i];
            maxsum=Math.max(maxsum,windosum);
         }
         return (double) maxsum/k;
        
    }
}