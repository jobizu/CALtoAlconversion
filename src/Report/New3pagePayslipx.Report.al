report 69035 "New 3 page Payslipx"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("No.") order(ascending) where(Status = const(Active));
            RequestFilterFields = "Pay Period Filter", "No.", "Posting Group", Paypoint;
            column(ArrEarnings_1_1_; ArrEarnings[1,1])
            {
            }
            column(ArrEarnings_1_2_; ArrEarnings[1,2])
            {
            }
            column(ArrEarnings_1_3_; ArrEarnings[1,3])
            {
            }
            column(ArrEarningsAmt_1_1_; ArrEarningsAmt[1,1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_2_; ArrEarningsAmt[1,2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_3_; ArrEarningsAmt[1,3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_1_4_; ArrEarnings[1,4])
            {
            }
            column(ArrEarningsAmt_1_4_; ArrEarningsAmt[1,4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_1_5_; ArrEarnings[1,5])
            {
            }
            column(ArrEarningsAmt_1_5_; ArrEarningsAmt[1,5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_1_6_; ArrEarnings[1,6])
            {
            }
            column(ArrEarningsAmt_1_6_; ArrEarningsAmt[1,6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_1_7_; ArrEarnings[1,7])
            {
            }
            column(ArrEarningsAmt_1_7_; ArrEarningsAmt[1,7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_1_8_; ArrEarnings[1,8])
            {
            }
            column(ArrEarningsAmt_1_8_; ArrEarningsAmt[1,8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_9_; ArrEarningsAmt[1,9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_10_; ArrEarningsAmt[1,10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_11_; ArrEarningsAmt[1,11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_12_; ArrEarningsAmt[1,12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_13_; ArrEarningsAmt[1,13])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_14_; ArrEarningsAmt[1,14])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_1_15_; ArrEarningsAmt[1,15])
            {
            }
            column(ArrEarningsAmt_1_16_; ArrEarningsAmt[1,16])
            {
            }
            column(ArrEarnings_1_9_; ArrEarnings[1,9])
            {
            }
            column(ArrEarnings_1_10_; ArrEarnings[1,10])
            {
            }
            column(ArrEarnings_1_11_; ArrEarnings[1,11])
            {
            }
            column(ArrEarnings_1_12_; ArrEarnings[1,12])
            {
            }
            column(ArrEarnings_1_13_; ArrEarnings[1,13])
            {
            }
            column(ArrEarnings_1_14_; ArrEarnings[1,14])
            {
            }
            column(ArrEarnings_1_15_; ArrEarnings[1,15])
            {
            }
            column(ArrEarnings_1_16_; ArrEarnings[1,16])
            {
            }
            column(ArrEarningsAmt_1_17_; ArrEarningsAmt[1,17])
            {
            }
            column(ArrEarnings_1_17_; ArrEarnings[1,17])
            {
            }
            column(ArrEarnings_1_18_; ArrEarnings[1,18])
            {
            }
            column(ArrEarnings_1_19_; ArrEarnings[1,19])
            {
            }
            column(ArrEarnings_1_20_; ArrEarnings[1,20])
            {
            }
            column(ArrEarnings_1_21_; ArrEarnings[1,21])
            {
            }
            column(ArrEarnings_1_22_; ArrEarnings[1,22])
            {
            }
            column(ArrEarnings_1_23_; ArrEarnings[1,23])
            {
            }
            column(ArrEarnings_1_25_; ArrEarnings[1,25])
            {
            }
            column(ArrEarnings_1_26_; ArrEarnings[1,26])
            {
            }
            column(ArrEarnings_1_34_; ArrEarnings[1,34])
            {
            }
            column(ArrEarnings_1_33_; ArrEarnings[1,33])
            {
            }
            column(ArrEarnings_1_32_; ArrEarnings[1,32])
            {
            }
            column(ArrEarnings_1_31_; ArrEarnings[1,31])
            {
            }
            column(ArrEarnings_1_30_; ArrEarnings[1,30])
            {
            }
            column(ArrEarnings_1_29_; ArrEarnings[1,29])
            {
            }
            column(ArrEarnings_1_28_; ArrEarnings[1,28])
            {
            }
            column(ArrEarnings_1_27_; ArrEarnings[1,27])
            {
            }
            column(ArrEarnings_1_41_; ArrEarnings[1,41])
            {
            }
            column(ArrEarnings_1_40_; ArrEarnings[1,40])
            {
            }
            column(ArrEarnings_1_39_; ArrEarnings[1,39])
            {
            }
            column(ArrEarnings_1_38_; ArrEarnings[1,38])
            {
            }
            column(ArrEarnings_1_37_; ArrEarnings[1,37])
            {
            }
            column(ArrEarnings_1_36_; ArrEarnings[1,36])
            {
            }
            column(ArrEarnings_1_35_; ArrEarnings[1,35])
            {
            }
            column(ArrEarningsAmt_1_33_; ArrEarningsAmt[1,33])
            {
            }
            column(ArrEarningsAmt_1_32_; ArrEarningsAmt[1,32])
            {
            }
            column(ArrEarningsAmt_1_31_; ArrEarningsAmt[1,31])
            {
            }
            column(ArrEarningsAmt_1_30_; ArrEarningsAmt[1,30])
            {
            }
            column(ArrEarningsAmt_1_29_; ArrEarningsAmt[1,29])
            {
            }
            column(ArrEarningsAmt_1_28_; ArrEarningsAmt[1,28])
            {
            }
            column(ArrEarningsAmt_1_27_; ArrEarningsAmt[1,27])
            {
            }
            column(ArrEarningsAmt_1_26_; ArrEarningsAmt[1,26])
            {
            }
            column(ArrEarningsAmt_1_25_; ArrEarningsAmt[1,25])
            {
            }
            column(ArrEarningsAmt_1_24_; ArrEarningsAmt[1,24])
            {
            }
            column(ArrEarningsAmt_1_23_; ArrEarningsAmt[1,23])
            {
            }
            column(ArrEarningsAmt_1_22_; ArrEarningsAmt[1,22])
            {
            }
            column(ArrEarningsAmt_1_21_; ArrEarningsAmt[1,21])
            {
            }
            column(ArrEarningsAmt_1_20_; ArrEarningsAmt[1,20])
            {
            }
            column(ArrEarningsAmt_1_19_; ArrEarningsAmt[1,19])
            {
            }
            column(ArrEarningsAmt_1_18_; ArrEarningsAmt[1,18])
            {
            }
            column(ArrEarnings_1_24_; ArrEarnings[1,24])
            {
            }
            column(ArrEarningsAmt_1_39_; ArrEarningsAmt[1,39])
            {
            }
            column(ArrEarningsAmt_1_38_; ArrEarningsAmt[1,38])
            {
            }
            column(ArrEarningsAmt_1_37_; ArrEarningsAmt[1,37])
            {
            }
            column(ArrEarningsAmt_1_36_; ArrEarningsAmt[1,36])
            {
            }
            column(ArrEarningsAmt_1_35_; ArrEarningsAmt[1,35])
            {
            }
            column(ArrEarningsAmt_1_34_; ArrEarningsAmt[1,34])
            {
            }
            column(ArrEarningsAmt_1_41_; ArrEarningsAmt[1,41])
            {
            }
            column(ArrEarningsAmt_1_40_; ArrEarningsAmt[1,40])
            {
            }
            column(ArrEarningsAmt_1_43_; ArrEarningsAmt[1,43])
            {
            }
            column(ArrEarningsAmt_1_42_; ArrEarningsAmt[1,42])
            {
            }
            column(ArrEarningsAmt_1_45_; ArrEarningsAmt[1,45])
            {
            }
            column(ArrEarningsAmt_1_44_; ArrEarningsAmt[1,44])
            {
            }
            column(ArrEarnings_1_45_; ArrEarnings[1,45])
            {
            }
            column(ArrEarnings_1_44_; ArrEarnings[1,44])
            {
            }
            column(ArrEarnings_1_43_; ArrEarnings[1,43])
            {
            }
            column(ArrEarnings_1_42_; ArrEarnings[1,42])
            {
            }
            column(ArrEarnings_2_1_; ArrEarnings[2,1])
            {
            }
            column(ArrEarnings_2_2_; ArrEarnings[2,2])
            {
            }
            column(ArrEarnings_2_3_; ArrEarnings[2,3])
            {
            }
            column(ArrEarnings_2_4_; ArrEarnings[2,4])
            {
            }
            column(ArrEarnings_2_5_; ArrEarnings[2,5])
            {
            }
            column(ArrEarnings_2_6_; ArrEarnings[2,6])
            {
            }
            column(ArrEarnings_2_7_; ArrEarnings[2,7])
            {
            }
            column(ArrEarningsAmt_2_1_; ArrEarningsAmt[2,1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_2_; ArrEarningsAmt[2,2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_3_; ArrEarningsAmt[2,3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_4_; ArrEarningsAmt[2,4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_5_; ArrEarningsAmt[2,5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_6_; ArrEarningsAmt[2,6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_7_; ArrEarningsAmt[2,7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_8_; ArrEarnings[2,8])
            {
            }
            column(ArrEarningsAmt_2_8_; ArrEarningsAmt[2,8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_2_9_; ArrEarningsAmt[2,9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_9_; ArrEarnings[2,9])
            {
            }
            column(ArrEarningsAmt_2_10_; ArrEarningsAmt[2,10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_10_; ArrEarnings[2,10])
            {
            }
            column(ArrEarningsAmt_2_11_; ArrEarningsAmt[2,11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_11_; ArrEarnings[2,11])
            {
            }
            column(ArrEarningsAmt_2_12_; ArrEarningsAmt[2,12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_12_; ArrEarnings[2,12])
            {
            }
            column(ArrEarningsAmt_2_13_; ArrEarningsAmt[2,13])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_13_; ArrEarnings[2,13])
            {
            }
            column(ArrEarningsAmt_2_14_; ArrEarningsAmt[2,14])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_2_14_; ArrEarnings[2,14])
            {
            }
            column(ArrEarningsAmt_2_15_; ArrEarningsAmt[2,15])
            {
            }
            column(ArrEarnings_2_15_; ArrEarnings[2,15])
            {
            }
            column(ArrEarningsAmt_2_16_; ArrEarningsAmt[2,16])
            {
            }
            column(ArrEarnings_2_16_; ArrEarnings[2,16])
            {
            }
            column(ArrEarningsAmt_2_17_; ArrEarningsAmt[2,17])
            {
            }
            column(ArrEarnings_2_17_; ArrEarnings[2,17])
            {
            }
            column(ArrEarnings_2_18_; ArrEarnings[2,18])
            {
            }
            column(ArrEarningsAmt_2_18_; ArrEarningsAmt[2,18])
            {
            }
            column(ArrEarnings_2_19_; ArrEarnings[2,19])
            {
            }
            column(ArrEarningsAmt_2_19_; ArrEarningsAmt[2,19])
            {
            }
            column(ArrEarnings_2_20_; ArrEarnings[2,20])
            {
            }
            column(ArrEarningsAmt_2_20_; ArrEarningsAmt[2,20])
            {
            }
            column(ArrEarnings_2_21_; ArrEarnings[2,21])
            {
            }
            column(ArrEarningsAmt_2_21_; ArrEarningsAmt[2,21])
            {
            }
            column(ArrEarnings_2_22_; ArrEarnings[2,22])
            {
            }
            column(ArrEarningsAmt_2_22_; ArrEarningsAmt[2,22])
            {
            }
            column(ArrEarnings_2_23_; ArrEarnings[2,23])
            {
            }
            column(ArrEarningsAmt_2_23_; ArrEarningsAmt[2,23])
            {
            }
            column(ArrEarningsAmt_2_24_; ArrEarningsAmt[2,24])
            {
            }
            column(ArrEarnings_2_24_; ArrEarnings[2,24])
            {
            }
            column(ArrEarnings_2_25_; ArrEarnings[2,25])
            {
            }
            column(ArrEarningsAmt_2_25_; ArrEarningsAmt[2,25])
            {
            }
            column(ArrEarnings_2_26_; ArrEarnings[2,26])
            {
            }
            column(ArrEarningsAmt_2_26_; ArrEarningsAmt[2,26])
            {
            }
            column(ArrEarnings_2_27_; ArrEarnings[2,27])
            {
            }
            column(ArrEarningsAmt_2_27_; ArrEarningsAmt[2,27])
            {
            }
            column(ArrEarnings_2_28_; ArrEarnings[2,28])
            {
            }
            column(ArrEarningsAmt_2_28_; ArrEarningsAmt[2,28])
            {
            }
            column(ArrEarnings_2_30_; ArrEarnings[2,30])
            {
            }
            column(ArrEarnings_2_29_; ArrEarnings[2,29])
            {
            }
            column(ArrEarningsAmt_2_30_; ArrEarningsAmt[2,30])
            {
            }
            column(ArrEarningsAmt_2_29_; ArrEarningsAmt[2,29])
            {
            }
            column(ArrEarnings_2_32_; ArrEarnings[2,32])
            {
            }
            column(ArrEarnings_2_31_; ArrEarnings[2,31])
            {
            }
            column(ArrEarningsAmt_2_32_; ArrEarningsAmt[2,32])
            {
            }
            column(ArrEarningsAmt_2_31_; ArrEarningsAmt[2,31])
            {
            }
            column(ArrEarnings_2_34_; ArrEarnings[2,34])
            {
            }
            column(ArrEarnings_2_33_; ArrEarnings[2,33])
            {
            }
            column(ArrEarningsAmt_2_33_; ArrEarningsAmt[2,33])
            {
            }
            column(ArrEarningsAmt_2_34_; ArrEarningsAmt[2,34])
            {
            }
            column(ArrEarnings_2_36_; ArrEarnings[2,36])
            {
            }
            column(ArrEarnings_2_35_; ArrEarnings[2,35])
            {
            }
            column(ArrEarningsAmt_2_36_; ArrEarningsAmt[2,36])
            {
            }
            column(ArrEarningsAmt_2_35_; ArrEarningsAmt[2,35])
            {
            }
            column(ArrEarnings_2_38_; ArrEarnings[2,38])
            {
            }
            column(ArrEarnings_2_37_; ArrEarnings[2,37])
            {
            }
            column(ArrEarningsAmt_2_38_; ArrEarningsAmt[2,38])
            {
            }
            column(ArrEarningsAmt_2_37_; ArrEarningsAmt[2,37])
            {
            }
            column(ArrEarnings_2_40_; ArrEarnings[2,40])
            {
            }
            column(ArrEarnings_2_39_; ArrEarnings[2,39])
            {
            }
            column(ArrEarningsAmt_2_39_; ArrEarningsAmt[2,39])
            {
            }
            column(ArrEarningsAmt_2_40_; ArrEarningsAmt[2,40])
            {
            }
            column(ArrEarnings_2_41_; ArrEarnings[2,41])
            {
            }
            column(ArrEarningsAmt_2_41_; ArrEarningsAmt[2,41])
            {
            }
            column(ArrEarningsAmt_2_42_; ArrEarningsAmt[2,42])
            {
            }
            column(ArrEarnings_2_42_; ArrEarnings[2,42])
            {
            }
            column(ArrEarningsAmt_2_43_; ArrEarningsAmt[2,43])
            {
            }
            column(ArrEarningsAmt_2_44_; ArrEarningsAmt[2,44])
            {
            }
            column(ArrEarnings_2_44_; ArrEarnings[2,44])
            {
            }
            column(ArrEarnings_2_43_; ArrEarnings[2,43])
            {
            }
            column(ArrEarningsAmt_2_45_; ArrEarningsAmt[2,45])
            {
            }
            column(ArrEarnings_2_45_; ArrEarnings[2,45])
            {
            }
            column(ArrEarnings_3_1_; ArrEarnings[3,1])
            {
            }
            column(ArrEarnings_3_2_; ArrEarnings[3,2])
            {
            }
            column(ArrEarnings_3_3_; ArrEarnings[3,3])
            {
            }
            column(ArrEarnings_3_4_; ArrEarnings[3,4])
            {
            }
            column(ArrEarnings_3_5_; ArrEarnings[3,5])
            {
            }
            column(ArrEarnings_3_6_; ArrEarnings[3,6])
            {
            }
            column(ArrEarnings_3_7_; ArrEarnings[3,7])
            {
            }
            column(ArrEarningsAmt_3_1_; ArrEarningsAmt[3,1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_2_; ArrEarningsAmt[3,2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_3_; ArrEarningsAmt[3,3])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_4_; ArrEarningsAmt[3,4])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_5_; ArrEarningsAmt[3,5])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_6_; ArrEarningsAmt[3,6])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_7_; ArrEarningsAmt[3,7])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_8_; ArrEarnings[3,8])
            {
            }
            column(ArrEarningsAmt_3_8_; ArrEarningsAmt[3,8])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarningsAmt_3_9_; ArrEarningsAmt[3,9])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_9_; ArrEarnings[3,9])
            {
            }
            column(ArrEarningsAmt_3_10_; ArrEarningsAmt[3,10])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_10_; ArrEarnings[3,10])
            {
            }
            column(ArrEarningsAmt_3_11_; ArrEarningsAmt[3,11])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_11_; ArrEarnings[3,11])
            {
            }
            column(ArrEarningsAmt_3_12_; ArrEarningsAmt[3,12])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_12_; ArrEarnings[3,12])
            {
            }
            column(ArrEarningsAmt_3_13_; ArrEarningsAmt[3,13])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_13_; ArrEarnings[3,13])
            {
            }
            column(ArrEarningsAmt_3_14_; ArrEarningsAmt[3,14])
            {
                DecimalPlaces = 0 : 0;
            }
            column(ArrEarnings_3_14_; ArrEarnings[3,14])
            {
            }
            column(ArrEarningsAmt_3_15_; ArrEarningsAmt[3,15])
            {
            }
            column(ArrEarnings_3_15_; ArrEarnings[3,15])
            {
            }
            column(ArrEarningsAmt_3_16_; ArrEarningsAmt[3,16])
            {
            }
            column(ArrEarnings_3_16_; ArrEarnings[3,16])
            {
            }
            column(ArrEarningsAmt_3_17_; ArrEarningsAmt[3,17])
            {
            }
            column(ArrEarnings_3_17_; ArrEarnings[3,17])
            {
            }
            column(ArrEarnings_3_18_; ArrEarnings[3,18])
            {
            }
            column(ArrEarningsAmt_3_18_; ArrEarningsAmt[3,18])
            {
            }
            column(ArrEarnings_3_19_; ArrEarnings[3,19])
            {
            }
            column(ArrEarningsAmt_3_19_; ArrEarningsAmt[3,19])
            {
            }
            column(ArrEarnings_3_20_; ArrEarnings[3,20])
            {
            }
            column(ArrEarningsAmt_3_20_; ArrEarningsAmt[3,20])
            {
            }
            column(ArrEarnings_3_21_; ArrEarnings[3,21])
            {
            }
            column(ArrEarningsAmt_3_21_; ArrEarningsAmt[3,21])
            {
            }
            column(ArrEarnings_3_22_; ArrEarnings[3,22])
            {
            }
            column(ArrEarningsAmt_3_22_; ArrEarningsAmt[3,22])
            {
            }
            column(ArrEarnings_3_23_; ArrEarnings[3,23])
            {
            }
            column(ArrEarningsAmt_3_23_; ArrEarningsAmt[3,23])
            {
            }
            column(ArrEarningsAmt_3_24_; ArrEarningsAmt[3,24])
            {
            }
            column(ArrEarnings_3_24_; ArrEarnings[3,24])
            {
            }
            column(ArrEarnings_3_25_; ArrEarnings[3,25])
            {
            }
            column(ArrEarningsAmt_3_25_; ArrEarningsAmt[3,25])
            {
            }
            column(ArrEarnings_3_26_; ArrEarnings[3,26])
            {
            }
            column(ArrEarningsAmt_3_26_; ArrEarningsAmt[3,26])
            {
            }
            column(ArrEarnings_3_27_; ArrEarnings[3,27])
            {
            }
            column(ArrEarningsAmt_3_27_; ArrEarningsAmt[3,27])
            {
            }
            column(ArrEarnings_3_28_; ArrEarnings[3,28])
            {
            }
            column(ArrEarningsAmt_3_28_; ArrEarningsAmt[3,28])
            {
            }
            column(ArrEarnings_3_30_; ArrEarnings[3,30])
            {
            }
            column(ArrEarnings_3_29_; ArrEarnings[3,29])
            {
            }
            column(ArrEarningsAmt_3_30_; ArrEarningsAmt[3,30])
            {
            }
            column(ArrEarningsAmt_3_29_; ArrEarningsAmt[3,29])
            {
            }
            column(ArrEarnings_3_32_; ArrEarnings[3,32])
            {
            }
            column(ArrEarnings_3_31_; ArrEarnings[3,31])
            {
            }
            column(ArrEarningsAmt_3_32_; ArrEarningsAmt[3,32])
            {
            }
            column(ArrEarningsAmt_3_31_; ArrEarningsAmt[3,31])
            {
            }
            column(ArrEarnings_3_33_; ArrEarnings[3,33])
            {
            }
            column(ArrEarningsAmt_3_33_; ArrEarningsAmt[3,33])
            {
            }
            column(ArrEarnings_3_34_; ArrEarnings[3,34])
            {
            }
            column(ArrEarningsAmt_3_34_; ArrEarningsAmt[3,34])
            {
            }
            column(ArrEarnings_3_36_; ArrEarnings[3,36])
            {
            }
            column(ArrEarnings_3_35_; ArrEarnings[3,35])
            {
            }
            column(ArrEarningsAmt_3_36_; ArrEarningsAmt[3,36])
            {
            }
            column(ArrEarningsAmt_3_35_; ArrEarningsAmt[3,35])
            {
            }
            column(ArrEarnings_3_38_; ArrEarnings[3,38])
            {
            }
            column(ArrEarnings_3_37_; ArrEarnings[3,37])
            {
            }
            column(ArrEarningsAmt_3_38_; ArrEarningsAmt[3,38])
            {
            }
            column(ArrEarningsAmt_3_37_; ArrEarningsAmt[3,37])
            {
            }
            column(ArrEarnings_3_40_; ArrEarnings[3,40])
            {
            }
            column(ArrEarnings_3_39_; ArrEarnings[3,39])
            {
            }
            column(ArrEarningsAmt_3_39_; ArrEarningsAmt[3,39])
            {
            }
            column(ArrEarningsAmt_3_40_; ArrEarningsAmt[3,40])
            {
            }
            column(ArrEarnings_3_41_; ArrEarnings[3,41])
            {
            }
            column(ArrEarningsAmt_3_41_; ArrEarningsAmt[3,41])
            {
            }
            column(ArrEarningsAmt_3_42_; ArrEarningsAmt[3,42])
            {
            }
            column(ArrEarnings_3_42_; ArrEarnings[3,42])
            {
            }
            column(ArrEarningsAmt_3_43_; ArrEarningsAmt[3,43])
            {
            }
            column(ArrEarningsAmt_3_44_; ArrEarningsAmt[3,44])
            {
            }
            column(ArrEarnings_3_44_; ArrEarnings[3,44])
            {
            }
            column(ArrEarnings_3_43_; ArrEarnings[3,43])
            {
            }
            column(ArrEarningsAmt_3_45_; ArrEarningsAmt[3,45])
            {
            }
            column(ArrEarnings_3_45_; ArrEarnings[3,45])
            {
            }
            column(Addr_1__2_; Addr[1][2])
            {
            }
            column(Addr_1__1_; Addr[1][1])
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___month_text___year4____; UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')))
            {
            }
            column(CoName; CoName)
            {
            }
            column(CoRec_Picture; CoRec.Picture)
            {
            }
            column(Addr_1__3_; Addr[1][3])
            {
            }
            column(Addr_2__3_; Addr[2][3])
            {
            }
            column(Addr_2__2_; Addr[2][2])
            {
            }
            column(Addr_2__1_; Addr[2][1])
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___month_text___year4_____Control1000000283; UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')))
            {
            }
            column(CoName_Control1000000284; CoName)
            {
            }
            column(CoRec_Picture_Control1000000285; CoRec.Picture)
            {
            }
            column(Addr_3__3_; Addr[3][3])
            {
            }
            column(Addr_3__2_; Addr[3][2])
            {
            }
            column(Addr_3__1_; Addr[3][1])
            {
            }
            column(UPPERCASE_FORMAT_DateSpecified_0___month_text___year4_____Control1000000300; UPPERCASE(FORMAT(DateSpecified,0,'<month text> <year4>')))
            {
            }
            column(CoName_Control1000000301; CoName)
            {
            }
            column(CoRec_Picture_Control1000000302; CoRec.Picture)
            {
            }
            column(Addr_1__4_; Addr[1][4])
            {
            }
            column(Addr_1__5_; Addr[1][5])
            {
            }
            column(Addr_1__6_; Addr[1][6])
            {
            }
            column(Addr_2__6_; Addr[2][6])
            {
            }
            column(Addr_2__5_; Addr[2][5])
            {
            }
            column(Addr_2__4_; Addr[2][4])
            {
            }
            column(Addr_3__6_; Addr[3][6])
            {
            }
            column(Addr_3__5_; Addr[3][5])
            {
            }
            column(Addr_3__4_; Addr[3][4])
            {
            }
            column(PayPointArr_1_1_; PayPointArr[1,1])
            {
            }
            column(BranchArr_1_1_; BranchArr[1,1])
            {
            }
            column(DeptArr_1_1_; DeptArr[1,1])
            {
            }
            column(PayPointArr_2_1_; PayPointArr[2,1])
            {
            }
            column(BranchArr_2_1_; BranchArr[2,1])
            {
            }
            column(DeptArr_2_1_; DeptArr[2,1])
            {
            }
            column(PayPointArr_3_1_; PayPointArr[3,1])
            {
            }
            column(BranchArr_3_1_; BranchArr[3,1])
            {
            }
            column(DeptArr_3_1_; DeptArr[3,1])
            {
            }
            column(MessageArr_1_1_; MessageArr[1,1])
            {
            }
            column(MessageArr_2_1_; MessageArr[2,1])
            {
            }
            column(MessageArr_3_1_; MessageArr[3,1])
            {
            }
            column(EARNINGSCaption; EARNINGSCaptionLbl)
            {
            }
            column(AMOUNTCaption; AMOUNTCaptionLbl)
            {
            }
            column(EmptyStringCaption; EmptyStringCaptionLbl)
            {
            }
            column(EARNINGSCaption_Control1000000054; EARNINGSCaption_Control1000000054Lbl)
            {
            }
            column(EmptyStringCaption_Control1000000055; EmptyStringCaption_Control1000000055Lbl)
            {
            }
            column(AMOUNTCaption_Control1000000083; AMOUNTCaption_Control1000000083Lbl)
            {
            }
            column(EARNINGSCaption_Control1000000048; EARNINGSCaption_Control1000000048Lbl)
            {
            }
            column(EmptyStringCaption_Control1000000049; EmptyStringCaption_Control1000000049Lbl)
            {
            }
            column(AMOUNTCaption_Control1000000180; AMOUNTCaption_Control1000000180Lbl)
            {
            }
            column(PAY_SLIPCaption; PAY_SLIPCaptionLbl)
            {
            }
            column(EMPLOYEE_NO_Caption; EMPLOYEE_NO_CaptionLbl)
            {
            }
            column(NAME_Caption; NAME_CaptionLbl)
            {
            }
            column(I_D_NO_Caption; I_D_NO_CaptionLbl)
            {
            }
            column(PAY_SLIPCaption_Control1000000282; PAY_SLIPCaption_Control1000000282Lbl)
            {
            }
            column(EMPLOYEE_NO_Caption_Control1000000291; EMPLOYEE_NO_Caption_Control1000000291Lbl)
            {
            }
            column(I_D_NO_Caption_Control1000000293; I_D_NO_Caption_Control1000000293Lbl)
            {
            }
            column(NAME_Caption_Control1000000294; NAME_Caption_Control1000000294Lbl)
            {
            }
            column(PAY_SLIPCaption_Control1000000299; PAY_SLIPCaption_Control1000000299Lbl)
            {
            }
            column(EMPLOYEE_NO_Caption_Control1000000303; EMPLOYEE_NO_Caption_Control1000000303Lbl)
            {
            }
            column(I_D_NO_Caption_Control1000000305; I_D_NO_Caption_Control1000000305Lbl)
            {
            }
            column(NAME_Caption_Control1000000306; NAME_Caption_Control1000000306Lbl)
            {
            }
            column(P_I_N_NO_Caption; P_I_N_NO_CaptionLbl)
            {
            }
            column(N_S_S_F_NO_Caption; N_S_S_F_NO_CaptionLbl)
            {
            }
            column(N_H_I_F_NO_Caption; N_H_I_F_NO_CaptionLbl)
            {
            }
            column(N_S_S_F_NO_Caption_Control1000000311; N_S_S_F_NO_Caption_Control1000000311Lbl)
            {
            }
            column(N_H_I_F_NO_Caption_Control1000000312; N_H_I_F_NO_Caption_Control1000000312Lbl)
            {
            }
            column(P_I_N_NO_Caption_Control1000000314; P_I_N_NO_Caption_Control1000000314Lbl)
            {
            }
            column(N_S_S_F_NO_Caption_Control1000000317; N_S_S_F_NO_Caption_Control1000000317Lbl)
            {
            }
            column(N_H_I_F_NO_Caption_Control1000000319; N_H_I_F_NO_Caption_Control1000000319Lbl)
            {
            }
            column(P_I_N_NO_Caption_Control1000000320; P_I_N_NO_Caption_Control1000000320Lbl)
            {
            }
            column(BRANCH_Caption; BRANCH_CaptionLbl)
            {
            }
            column(PAYPOINT_Caption; PAYPOINT_CaptionLbl)
            {
            }
            column(DEPARTMENT_Caption; DEPARTMENT_CaptionLbl)
            {
            }
            column(BRANCH_Caption_Control1000000334; BRANCH_Caption_Control1000000334Lbl)
            {
            }
            column(PAYPOINT_Caption_Control1000000335; PAYPOINT_Caption_Control1000000335Lbl)
            {
            }
            column(DEPARTMENT_Caption_Control1000000336; DEPARTMENT_Caption_Control1000000336Lbl)
            {
            }
            column(BRANCH_Caption_Control1000000340; BRANCH_Caption_Control1000000340Lbl)
            {
            }
            column(PAYPOINT_Caption_Control1000000341; PAYPOINT_Caption_Control1000000341Lbl)
            {
            }
            column(DEPARTMENT_Caption_Control1000000342; DEPARTMENT_Caption_Control1000000342Lbl)
            {
            }
            column(Employee_No_; "No.")
            {
            }

            trigger OnPreDataItem()
            begin
                 CoRec.CALCFIELDS(Picture);

                NoOfRecords := COUNT;
                NoOfColumns := 3;
            end;

            trigger OnAfterGetRecord()
            begin
                RecordNo := RecordNo + 1;
                ColumnNo := ColumnNo + 1;

                /*
                 CLEAR(Addr);
                 CLEAR(DeptArr);
                 CLEAR(BasicPay);
                 CLEAR(EmpArray);
                 CLEAR(ArrEarnings);
                 CLEAR(ArrEarningsAmt);

                 */

                FOR j:=1  TO 60 DO
                BEGIN
                    ArrEarnings[ColumnNo,j]:='';
                    ArrEarningsAmt[ColumnNo,j]:='';
                    BalanceArray[ColumnNo,j]:=0;
                END;

                 GrossPay:=0;
                 TotalDeduction:=0;
                 LoanBal:=0;
                 NetPay:=0;
                 Addr[ColumnNo][1]:=Employee."No.";
                 Addr[ColumnNo][2]:=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                 Addr[ColumnNo][3]:=Employee."ID Number";
                 Addr[ColumnNo][4]:=Employee."P.I.N";
                 Addr[ColumnNo][5]:=Employee."Social Security No.";
                 Addr[ColumnNo][6]:=Employee."N.H.I.F No";


                Employee.CALCFIELDS(Employee.Department,Employee.Branch,Employee.Paypoint);

                DeptArr[ColumnNo,1]:=Employee.Department;
                BranchArr[ColumnNo,1]:=Employee.Branch;
                PayPointArr[ColumnNo,1]:=Employee.Paypoint;



                IF PostinGrp.GET(Employee."Posting Group") THEN BEGIN
                IF PostinGrp."Payslip Message"<>'' THEN
                 MessageArr[ColumnNo,1]:=PostinGrp."Payslip Message"
                 ELSE
                 MessageArr[ColumnNo,1]:='';
                END;

                 // get Department Name
                 DimVal.RESET;
                 DimVal.SETRANGE(DimVal.Code,Employee."Global Dimension 1 Code");
                 DimVal.SETRANGE("Global Dimension No.",1);
                 IF DimVal.FIND('-') THEN
                 //DeptArr[ColumnNo,1]:=DimVal.Name;

                // Get Basic Salary
                Earn.RESET;
                Earn.SETRANGE(Earn."Basic Salary Code",TRUE);
                IF Earn.FIND('-') THEN BEGIN
                  AssignMatrix.RESET;
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                  AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                  AssignMatrix.SETRANGE(AssignMatrix.Code,Earn.Code);
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                  /*IF AssignMatrix.FIND('-') THEN BEGIN
                   BasicPay[ColumnNo,1]:=Earn.Description;
                  // EmpArray[ColumnNo,1]:=AssignMatrix.Amount;
                   EVALUATE( EmpArray[ColumnNo,1],FORMAT(AssignMatrix.Amount));
                    EmpArray[ColumnNo,1]:=ChckRound(EmpArray[ColumnNo,1]);

                   GrossPay:=GrossPay+AssignMatrix.Amount;
                  END;*/
                END;
                i:=1;
                Earn.RESET;
                Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Normal Earning");
                Earn.SETRANGE(Earn."Non-Cash Benefit",FALSE);
                IF Earn.FIND('-') THEN BEGIN
                 REPEAT
                  AssignMatrix.RESET;
                  AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                  AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                  //AssignMatrix.SETRANGE(AssignMatrix."Basic Salary Code",FALSE);
                  AssignMatrix.SETRANGE(Code,Earn.Code);
                  IF AssignMatrix.FIND('-') THEN BEGIN
                   REPEAT
                    ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                    EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(AssignMatrix.Amount));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                    GrossPay:=GrossPay+AssignMatrix.Amount;
                     i:=i+1;
                   UNTIL AssignMatrix.NEXT=0;
                  END;
                 UNTIL Earn.NEXT=0;
                 END;

                    ArrEarnings[ColumnNo,i]:='GROSS PAY';
                    EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ROUND(GrossPay,1)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                    i:=i+1;

                    ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';


                    //ArrEarnings[ColumnNo,i]:='_______________________________________________';
                    //ArrEarningsAmt[ColumnNo,i]:='_______________________________________________';

                    i:=i+1;

                    // taxation
                    ArrEarnings[ColumnNo,i]:='TAXATIONS';

                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';


                   // i:=i+1;

                    // Non Cash Benefits
                   Earn.RESET;
                   Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Normal Earning");
                   Earn.SETRANGE(Earn."Non-Cash Benefit",TRUE);
                    IF Earn.FIND('-') THEN BEGIN
                     REPEAT
                      AssignMatrix.RESET;
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                      AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                      AssignMatrix.SETRANGE(AssignMatrix."Basic Salary Code",FALSE);
                      AssignMatrix.SETRANGE(Code,Earn.Code);
                      IF AssignMatrix.FIND('-') THEN BEGIN
                       REPEAT
                        ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                        EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ROUND(AssignMatrix.Amount,1)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                        i:=i+1;
                       UNTIL AssignMatrix.NEXT=0;
                      END;
                     UNTIL Earn.NEXT=0;
                    END;

                    // end of non cash

                     AssignMatrix.RESET;
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                      AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Deduction);
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");

                    AssignMatrix.SETRANGE(AssignMatrix.Paye,TRUE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                    /*  ArrEarnings[ColumnNo,i]:='Less Pension contribution benefit';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."Less Pension Contribution")));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);*/

                     TaxableAmt:=0;
                     PAYE:=0;

                     TaxableAmt:=AssignMatrix."Taxable amount";
                     PAYE:=AssignMatrix.Amount;

                    END;

                    i:=i+1;
                    Earn.RESET;
                    Earn.SETRANGE(Earn."Earning Type",Earn."Earning Type"::"Owner Occupier");
                    IF Earn.FIND('-') THEN BEGIN
                     REPEAT
                      AssignMatrix.RESET;
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                      AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                      AssignMatrix.SETRANGE(AssignMatrix."Basic Salary Code",FALSE);
                      AssignMatrix.SETRANGE(Code,Earn.Code);
                      IF AssignMatrix.FIND('-') THEN BEGIN
                       REPEAT
                        ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                        EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(AssignMatrix.Amount));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                       i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                   UNTIL Earn.NEXT=0;
                  END;

                  // Taxable amount
                      ArrEarnings[ColumnNo,i]:='Taxable Amount';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(TaxableAmt)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                    i:=i+1;


                     AssignMatrix.RESET;
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                      AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Deduction);
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");

                    AssignMatrix.SETRANGE(AssignMatrix.Paye,TRUE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='Defined Contribution';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."Less Pension Contribution")));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                     TaxableAmt:=0;
                     PAYE:=0;

                     TaxableAmt:=AssignMatrix."Taxable amount";
                     PAYE:=AssignMatrix.Amount;

                    END;


                   i:=i+1;


                      ArrEarnings[ColumnNo,i]:='Tax Charged';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(ROUND(PAYE,1))));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                    i:=i+1;

                // Relief
                    Earn.RESET;
                    Earn.SETFILTER(Earn."Earning Type",'%1|%2',Earn."Earning Type"::"Tax Relief",
                    Earn."Earning Type"::"Insurance Relief");
                    IF Earn.FIND('-') THEN BEGIN
                     REPEAT
                      AssignMatrix.RESET;
                      AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                      AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Payment);
                      AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                      AssignMatrix.SETRANGE(AssignMatrix."Basic Salary Code",FALSE);
                      AssignMatrix.SETRANGE(Code,Earn.Code);
                      IF AssignMatrix.FIND('-') THEN BEGIN
                       REPEAT
                        ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                        EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix.Amount)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                       i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                   UNTIL Earn.NEXT=0;
                  END;
                    ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';


                     i:=i+1;


                      // Deductions
                    ArrEarnings[ColumnNo,i]:='DEDUCTIONS';
                    ArrEarningsAmt[ColumnNo,i]:=''; //
                    i:=i+1;

                     ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';


                    i:=i+1;

                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETRANGE(Type,AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,TRUE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix.Amount)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                    END;

                    i:=i+1;

                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                   // AssignMatrix.SETRANGE(AssignMatrix.Shares,FALSE);
                   // AssignMatrix.SETRANGE(AssignMatrix."Insurance Code",FALSE);

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT

                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix.Amount)));


                      ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);


                      //Get balances+Contributions summary

                     IF Deduct.GET(AssignMatrix.Code) THEN
                     BEGIN
                      IF Deduct."Show Balance" THEN
                      BEGIN
                     IF LoanBalances.GET(AssignMatrix."Reference No",AssignMatrix.Code) THEN
                     BEGIN

                     LoanBalances.SETRANGE(LoanBalances."Date filter",DateSpecified);
                     LoanBalances.CALCFIELDS(LoanBalances."Total Repayment");
                     // MESSAGE('%1 Loan amount=%2',LoanBalances."Total Repayment",LoanBalances."Approved Amount");
                     BalanceArray[ColumnNo,i]:=(LoanBalances."Approved Amount"+LoanBalances."Total Repayment");
                     END
                     ELSE
                     BEGIN
                      Deduct.SETRANGE(Deduct."Employee Filter",Employee."No.");
                      Deduct.CALCFIELDS(Deduct."Total Amount");
                      BalanceArray[ColumnNo,i]:=ABS(Deduct."Total Amount");
                      END;
                     END;
                     END;
                      i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                /*//i:=i+1;
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix."Insurance Code",TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'842');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;

                 // i:=i+1;
                IF   Totalcoopshares>0 THEN BEGIN

                      ArrEarnings[ColumnNo,i]:='INSURANCES';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                        i:=i+1;
                END;


                //i:=i+1;
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'853');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;

                 // i:=i+1;
                IF   Totalcoopshares>0 THEN BEGIN

                      ArrEarnings[ColumnNo,i]:='COOP. SOCIETY SHARES';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                        i:=i+1;
                END;


                //i:=i+1;
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'832');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;

                 // i:=i+1;
                IF   Totalcoopshares>0 THEN BEGIN

                      ArrEarnings[ColumnNo,i]:='SPORTS/SOCIAL WELFARE';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                        i:=i+1;
                END;



                //i:=i+1;
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'866');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;

                 // i:=i+1;
                IF   Totalcoopshares>0 THEN BEGIN

                      ArrEarnings[ColumnNo,i]:='SACCO BBF/SINKING FUND';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                        i:=i+1;
                END;



                //i:=i+1;
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'854');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);

                     UNTIL AssignMatrix.NEXT=0;
                     END;


                 IF   Totalcoopshares>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='COOP. SOCIETY INVESTMENTS';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                      i:=i+1;
                  END;

                //i:=i+1;
                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'869');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                    // MESSAGE('HAPO');
                    //  ArrEarnings[1,i]:=AssignMatrix.Description;
                     // EVALUATE(ArrEarningsAmt[1,i],FORMAT(ABS(AssignMatrix.Amount)));
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                     // MESSAGE('%1',Totalcoopshares);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                     // i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                     END;

                 // i:=i+1;
                 IF   Totalcoopshares>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='COOP. INTEREST';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                i:=i+1;
                END;



                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'832');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                    // MESSAGE('HAPO');
                    //  ArrEarnings[1,i]:=AssignMatrix.Description;
                     // EVALUATE(ArrEarningsAmt[1,i],FORMAT(ABS(AssignMatrix.Amount)));
                      Totalcoopshares:=Totalcoopshares+ABS(AssignMatrix.Amount);
                     // MESSAGE('%1',Totalcoopshares);
                      TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                     // i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                     END;

                 // i:=i+1;
                 IF   Totalcoopshares>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='SPORTS/SOCIAL WELFARE';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Totalcoopshares)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                      Totalcoopshares:=0;
                i:=i+1;
                END; */




                    ArrEarnings[ColumnNo,i]:='TOTAL DEDUCTIONS';
                    EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ROUND(TotalDeduction,1)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                    i:=i+1;

                     ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';

                    i:=i+1;
                   // Net Pay
                    ArrEarnings[ColumnNo,i]:='NET PAY';
                    //NetPay:=GrossPay-TotalDeduction;

                    IF GrossPay>0 THEN
                    NetPay:=GrossPay-TotalDeduction
                    ELSE
                    NetPay:=GrossPay+TotalDeduction;

                //ushindi......skip slip if net pay is zero
                ///IF NetPay=0 THEN
                //CurrReport.SKIP;

                    EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ROUND(NetPay,1)));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                    i:=i+1;

                     ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';

                  i:=i+1;

                       //Information
                    ArrEarnings[ColumnNo,i]:='INFORMATION';

                    i:=i+1;

                    ArrEarnings[ColumnNo,i]:='************************************************';
                    ArrEarningsAmt[ColumnNo,i]:='***********************************************';

                 i:=i+1;
                /*
                Ded.RESET;
                Ded.SETRANGE(Ded."Tax deductible",TRUE);
                Ded.SETRANGE(Ded."Date Filter",0D,DateSpecified);
                Ded.SETRANGE(Ded."Employee Filter",Employee."No.");
                Ded.SETRANGE(Ded.Description,'NSSF');
                IF Ded.FIND('-') THEN
                REPEAT
                Ded.CALCFIELDS(Ded."Total Amount",Ded."Total Amount Employer");
                  ArrEarnings[ColumnNo,i]:=Ded.Description+'  (Company YTD)';
                  EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Ded."Total Amount Employer")));
                  ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                  i:=i+1;

                  ArrEarnings[ColumnNo,i]:=Ded.Description + ' (Self YTD)';
                  EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(Ded."Total Amount")));
                  ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                  i:=i+1;



                UNTIL Ded.NEXT=0;
                */



                ///Retirement benefits-Company
                  AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT

                IF  AssignMatrix."Employer Amount">0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description+'  (Company)';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."Employer Amount")));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                     i:=i+1;

                END;
                     UNTIL AssignMatrix.NEXT=0;
                    END;
                //End Retirement benefits-Company

                //show closing balance

                    AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                   // AssignMatrix.SETRANGE(AssignMatrix.Shares,FALSE);
                   // AssignMatrix.SETRANGE(AssignMatrix."Insurance Code",FALSE);

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT

                IF Ded.GET(AssignMatrix.Code) THEN BEGIN
                IF Ded."Show on Payslip Information"=TRUE THEN BEGIN

                      IF AssignMatrix."Closing Balance">0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description;
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."Closing Balance")));
                      i:=i+1
                      END;
                END;
                END;
                UNTIL AssignMatrix.NEXT=0;

                END;

                //end




                //Days Worked/Hours worked
                  AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Payment);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                   // AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                   // AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT

                    IF Earn.GET(AssignMatrix.Code) THEN BEGIN

                    IF Earn."Show No.of Days"=TRUE THEN BEGIN
                      IF AssignMatrix."Days Worked/Lost">0 THEN BEGIN

                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description+'-(DAYS)';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."Days Worked/Lost")));
                      i:=i+1
                      END;

                   END;
                   END;
                   UNTIL AssignMatrix.NEXT=0;
                   END;

                //Hours Worked
                  AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Payment);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                   // AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                   // AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT

                    IF Earn.GET(AssignMatrix.Code) THEN BEGIN

                    IF Earn."Show No.of Hours"=TRUE THEN BEGIN
                      //IF ((AssignMatrix."No. Of Hours">0) AND (AssignMatrix."Days Worked/Lost"=0)) THEN BEGIN
                        IF (AssignMatrix."No. Of Hours">0) THEN BEGIN

                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description+'-(HRS)';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."No. Of Hours")));
                      i:=i+1
                      END;

                   END;
                   END;
                   UNTIL AssignMatrix.NEXT=0;
                   END;











                /*   AssignMatrix.RESET;
                    AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                    REPEAT
                      ArrEarnings[ColumnNo,i]:=AssignMatrix.Description+'  (Authority)';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(AssignMatrix."Employer Amount")));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                     i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                    END;

                    //i:=i+1;

                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix.Description,'NSSF');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                       Totalnssf:=Totalnssf+ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                   IF  Totalnssf>0 THEN BEGIN
                     ArrEarnings[ColumnNo,i]:='NSSF (YTD)';
                     EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(Totalnssf));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                    i:=i+1;
                    Totalnssf:=0;
                END;

                    {
                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     IF AssignMatrix.Description <> 'NSSF' THEN BEGIN

                    // ArrEarnings[1,i]:=AssignMatrix.Description+' (YTD)';
                    // LoanBal:=ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                    // EVALUATE(ArrEarningsAmt[1,i],FORMAT(ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount)));
                    //ArrEarningsAmt[1,i]:=ChckRound(ArrEarningsAmt[1,i]);
                       Totalpension:=Totalpension+ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                      // i:=i+1;
                      END;
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                   IF  Totalpension>0 THEN BEGIN
                     ArrEarnings[ColumnNo,i]:='PENSIONS (YTD)';
                   // ArrEarningsAmt[ColumnNo,i]:=Totalpension;
                     EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(Totalpension));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                    i:=i+1;
                    Totalpension:=0;
                END;
                }


                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                      Totalnssf:=Totalnssf+ABS(AssignMatrix."Opening Balance Company")+ABS(AssignMatrix."Employer Amount");
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                   IF  Totalnssf>0 THEN BEGIN
                     ArrEarnings[ColumnNo,i]:='NSSF (YTD) AUTHORITY';
                     EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(Totalnssf));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                    i:=i+1;
                    Totalnssf:=0;
                   END;

                  {

                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Deduction);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Retirement,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     IF AssignMatrix.Description <> 'NSSF' THEN BEGIN
                      Totalpension:=Totalpension+ABS(AssignMatrix."Opening Balance Company")+ABS(AssignMatrix."Employer Amount");
                        END;
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                   IF  Totalpension>0 THEN BEGIN
                     ArrEarnings[ColumnNo,i]:='PENSIONS (YTD) AUTHORITY';
                     EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(Totalpension));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);
                    i:=i+1;
                    Totalpension:=0;
                   END;
                   }
                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'853');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     LoanBal:=LoanBal+ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                 IF   LoanBal>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='COOP. SOCIETY SHARES';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(LoanBal)));
                      ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                     LoanBal:=0;
                      i:=i+1;
                  END;


                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'866');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     LoanBal:=LoanBal+ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                 IF   LoanBal>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='SACCO BBF/SINKING FUND';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(LoanBal)));
                      ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                     LoanBal:=0;
                      i:=i+1;
                  END;


                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'854');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     LoanBal:=LoanBal+ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                 IF   LoanBal>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='COOP. SOCIETY INVESTMENTS';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(LoanBal)));
                      ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                     LoanBal:=0;
                      i:=i+1;
                  END;

                    AssignMatrix.RESET;
                   // AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1|%2',AssignMatrix.Type::Deduction,AssignMatrix.Type::Loan);
                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Shares,TRUE);
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    AssignMatrix.SETRANGE(AssignMatrix."Main Deduction Code",'869');

                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     LoanBal:=LoanBal+ABS(AssignMatrix."Opening Balance")+ABS(AssignMatrix.Amount);
                     UNTIL AssignMatrix.NEXT=0;
                     END;
                 IF   LoanBal>0 THEN BEGIN
                      ArrEarnings[ColumnNo,i]:='COOP. INTEREST';
                      EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(ABS(LoanBal)));
                      ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                     LoanBal:=0;
                      i:=i+1;
                  END;


                   // i:=i+1;

                   LoanBalances.RESET;
                   LoanBalances.SETRANGE(LoanBalances."Employee No",Employee."No.");
                  // AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                   // AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                   IF LoanBalances.FIND('-') THEN BEGIN
                    REPEAT
                   ArrEarnings[ColumnNo,i]:=LoanBalances.Description;

                     // EVALUATE(ArrEarningsAmt[1,i],FORMAT(ABS(AssignMatrix."Opening Balance")));
                     // EVALUATE(ArrEarningsAmt[1,i],FORMAT(ABS(AssignMatrix.Amount)));
                     LoanBal:=LoanBalances."Approved Amount";//+ABS(AssignMatrix.Amount);


                    AssignMatrix.RESET;
                    //AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                    AssignMatrix.SETFILTER(Type,'%1',AssignMatrix.Type::Loan);
                    AssignMatrix.SETFILTER(AssignMatrix.Description,LoanBalances.Description);

                    AssignMatrix.SETRANGE(AssignMatrix."Employee No",Employee."No.");
                    AssignMatrix.SETRANGE(AssignMatrix.Paye,FALSE);
                    IF AssignMatrix.FIND('-') THEN BEGIN
                     REPEAT
                     // ArrEarnings[1,i]:=AssignMatrix.Description;
                     // EVALUATE(ArrEarningsAmt[1,i],FORMAT(ABS(AssignMatrix.Amount)));
                      TotalRepayment:=TotalRepayment+ABS(AssignMatrix.Amount);
                      //i:=i+1;
                     UNTIL AssignMatrix.NEXT=0;
                      END;
                 EVALUATE(ArrEarningsAmt[ColumnNo,i],FORMAT(LoanBal-TotalRepayment));
                    ArrEarningsAmt[ColumnNo,i]:=ChckRound(ArrEarningsAmt[ColumnNo,i]);

                     // TotalDeduction:=TotalDeduction+ABS(AssignMatrix.Amount);
                      i:=i+1;
                      LoanBal:=0;
                      TotalRepayment:=0;

                   UNTIL LoanBalances.NEXT=0;
                     END;

                */
                   // i:=i+1;

                    ArrEarnings[ColumnNo,i]:='************************************************';
                    ArrEarningsAmt[ColumnNo,i]:='***********************************************';







                       i:=i+1;
                    ArrEarnings[ColumnNo,i]:='BANK DETAILS';
                    // Employee details
                     i:=i+1;

                        ArrEarnings[ColumnNo,i]:='************************************************';
                   ArrEarningsAmt[ColumnNo,i]:='***********************************************';

                    /* i:=i+1;

                    ArrEarnings[ColumnNo,i]:='P.I.N';
                    ArrEarningsAmt[ColumnNo,i]:=Employee."P.I.N";
                     */

                    i:=i+1;
                    IF EmpBank.GET("Employee's Bank","Bank Branch") THEN BEGIN
                     BankName:=EmpBank."Bank Name";
                     BankBranch2:=EmpBank."Branch Name";
                      END ELSE BEGIN
                     BankName:='';
                     BankBranch2:='';
                     END;


                    ArrEarnings[ColumnNo,i]:='EMPLOYEE BANK::';
                    ArrEarningsAmt[ColumnNo,i]:=BankName;

                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='BRANCH::';
                    ArrEarningsAmt[ColumnNo,i]:=BankBranch2;

                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='ACCOUNT NO::';
                    ArrEarningsAmt[ColumnNo,i]:=Employee."Bank Account Number";

                   /*
                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='NSSF No';
                    ArrEarningsAmt[ColumnNo,i]:=Employee."Social Security No.";
                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='NHIF No';
                    ArrEarningsAmt[ColumnNo,i]:=Employee."N.H.I.F No";

                */
                    // removed for kawacom
                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='';


                    i:=i+1;
                   // ArrEarnings[ColumnNo,i]:='MAY GOD BLESS YOU';


                    i:=i+1;
                    ArrEarnings[ColumnNo,i]:='*******End of Payslip********';


                //COMPRESSARRAY(ArrEarnings[ColumnNo]);
                //COMPRESSARRAY(ArrEarningsAmt[ColumnNo]);

                IF (RecordNo = NoOfRecords) AND (ColumnNo<2)  THEN BEGIN
                  FOR x := ColumnNo + 1 TO NoOfColumns DO
                   BEGIN
                    CLEAR(ArrEarnings[x]);
                    CLEAR(ArrEarningsAmt[x]);
                   END;

                  ColumnNo := 0;
                END ELSE BEGIN
                  IF ColumnNo = NoOfColumns THEN
                    ColumnNo := 0;
                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/New3pagePayslipx.rdlc';
        }
    }

    var
        Addr: array[10,30] of Text[250];
        NoOfRecords: Integer;
        RecordNo: Integer;
        NoOfColumns: Integer;
        ColumnNo: Integer;
        i: Integer;
        AmountRemaining: Decimal;
        IncomeTax: Decimal;
        PayPeriod: Record "Payroll PeriodX";
        PayPeriodtext: Text[30];
        BeginDate: Date;
        DateSpecified: Date;
        EndDate: Date;
        EmpBank: Record "Employee Bank AccountX";
        BankName: Text[30];
        BasicSalary: Decimal;
        TaxableAmt: Decimal;
        RightBracket: Boolean;
        NetPay: Decimal;
        PayPeriodRec: Record "Payroll PeriodX";
        PayDeduct: Record "Assignment Matrix-X";
        EmpRec: Record Employee;
        EmpNo: Code[10];
        TaxableAmount: Decimal;
        PAYE: Decimal;
        ArrEarnings: array[3,100] of Text[250];
        ArrDeductions: array[3,100] of Text[250];
        Index: Integer;
        Index1: Integer;
        j: Integer;
        ArrEarningsAmt: array[3,100] of Text[60];
        ArrDeductionsAmt: array[3,100] of Decimal;
        BalanceArray: array[3,100] of Decimal;
        Year: Integer;
        EmpArray: array[10,15] of Text[30];
        HoldDate: Date;
        DenomArray: array[3,12] of Text[50];
        NoOfUnitsArray: array[3,12] of Integer;
        AmountArray: array[3,12] of Decimal;
        PayModeArray: array[3] of Text[30];
        HoursArray: array[3,60] of Decimal;
        CompRec: Record "Human Resources Setup";
        HseLimit: Decimal;
        ExcessRetirement: Decimal;
        CfMpr: Decimal;
        relief: Decimal;
        TaxCode: Code[10];
        HoursBal: Decimal;
        Pay: Record EarningsX;
        Ded: Record DeductionsX;
        HoursArrayD: array[3,60] of Decimal;
        BankBranch: Text[30];
        CoName: Text[230];
        retirecontribution: Decimal;
        EarngingCount: Integer;
        DeductionCount: Integer;
        EarnAmount: Decimal;
        GrossTaxCharged: Decimal;
        DimVal: Record "Dimension Value";
        Department: Text[60];
        LowInterestBenefits: Decimal;
        SpacePos: Integer;
        NetPayLength: Integer;
        AmountText: Text[30];
        DecimalText: Text[30];
        DecimalAMT: Decimal;
        InsuranceRelief: Decimal;
        InsuranceReliefText: Text[30];
        PayrollCodeunit: Codeunit Payroll1;
        IncometaxNew: Decimal;
        NewRelief: Decimal;
        TaxablePayNew: Decimal;
        InsuranceReliefNew: Decimal;
        TaxChargedNew: Decimal;
        finalTax: Decimal;
        TotalBenefits: Decimal;
        RetireCont: Decimal;
        TotalQuarters: Decimal;
        "Employee Payroll": Record Employee;
        PayMode: Text[30];
        Intex: Integer;
        NetPay1: Decimal;
        Principal: Decimal;
        Interest: Decimal;
        Desc: Text[50];
        dedrec: Record DeductionsX;
        RoundedNetPay: Decimal;
        diff: Decimal;
        CFWD: Decimal;
        Nssfcomptext: Text[30];
        Nssfcomp: Decimal;
        LoanDesc: Text[60];
        LoanDesc1: Text[60];
        Deduct: Record DeductionsX;
        OriginalLoan: Decimal;
        LoanBalance: Decimal;
        Message1: Text[250];
        Message2: array[3,1] of Text[250];
        DeptArr: array[3,1] of Text[60];
        BankBranch2: Text[100];
        BasicPay: array[3,1] of Text[250];
        InsurEARN: Decimal;
        HasInsurance: Boolean;
        RoundedAmt: Decimal;
        TerminalDues: Decimal;
        Earn: Record EarningsX;
        AssignMatrix: Record "Assignment Matrix-X";
        RoundingDesc: Text[60];
        BasicChecker: Decimal;
        CoRec: Record "Company Information";
        GrossPay: Decimal;
        TotalDeduction: Decimal;
        PayrollMonth: Date;
        PayrollMonthText: Text[30];
        GetPaye: Codeunit Payroll1;
        PayeeTest: Decimal;
        GetGroup: Codeunit Payroll1;
        GroupCode: Code[20];
        CUser: Code[20];
        x: Integer;
        LoanBal: Decimal;
        SharesBalance: Decimal;
        LoanBalances: Record "Loan Application";
        TotalRepayment: Decimal;
        Totalnssf: Decimal;
        Totalpension: Decimal;
        Totalcoopshares: Decimal;
        BranchArr: array[3,1] of Text[60];
        PayPointArr: array[3,1] of Text[60];
        PostinGrp: Record "Employee Posting GroupX";
        MessageArr: array[3,1] of Text[250];
        EARNINGSCaptionLbl: Label 'EARNINGS';
        AMOUNTCaptionLbl: Label 'AMOUNT';
        EmptyStringCaptionLbl: Label '*********************************************************';
        EARNINGSCaption_Control1000000054Lbl: Label 'EARNINGS';
        EmptyStringCaption_Control1000000055Lbl: Label '***************************************************************';
        AMOUNTCaption_Control1000000083Lbl: Label 'AMOUNT';
        EARNINGSCaption_Control1000000048Lbl: Label 'EARNINGS';
        EmptyStringCaption_Control1000000049Lbl: Label '***************************************************************';
        AMOUNTCaption_Control1000000180Lbl: Label 'AMOUNT';
        PAY_SLIPCaptionLbl: Label 'PAY SLIP';
        EMPLOYEE_NO_CaptionLbl: Label 'EMPLOYEE NO:';
        NAME_CaptionLbl: Label 'NAME:';
        I_D_NO_CaptionLbl: Label 'I.D NO:';
        PAY_SLIPCaption_Control1000000282Lbl: Label 'PAY SLIP';
        EMPLOYEE_NO_Caption_Control1000000291Lbl: Label 'EMPLOYEE NO:';
        I_D_NO_Caption_Control1000000293Lbl: Label 'I.D NO:';
        NAME_Caption_Control1000000294Lbl: Label 'NAME:';
        PAY_SLIPCaption_Control1000000299Lbl: Label 'PAY SLIP';
        EMPLOYEE_NO_Caption_Control1000000303Lbl: Label 'EMPLOYEE NO:';
        I_D_NO_Caption_Control1000000305Lbl: Label 'I.D NO:';
        NAME_Caption_Control1000000306Lbl: Label 'NAME:';
        P_I_N_NO_CaptionLbl: Label 'P.I.N NO:';
        N_S_S_F_NO_CaptionLbl: Label 'N.S.S.F NO:';
        N_H_I_F_NO_CaptionLbl: Label 'N.H.I.F NO:';
        N_S_S_F_NO_Caption_Control1000000311Lbl: Label 'N.S.S.F NO:';
        N_H_I_F_NO_Caption_Control1000000312Lbl: Label 'N.H.I.F NO:';
        P_I_N_NO_Caption_Control1000000314Lbl: Label 'P.I.N NO:';
        N_S_S_F_NO_Caption_Control1000000317Lbl: Label 'N.S.S.F NO:';
        N_H_I_F_NO_Caption_Control1000000319Lbl: Label 'N.H.I.F NO:';
        P_I_N_NO_Caption_Control1000000320Lbl: Label 'P.I.N NO:';
        BRANCH_CaptionLbl: Label 'BRANCH:';
        PAYPOINT_CaptionLbl: Label 'PAYPOINT:';
        DEPARTMENT_CaptionLbl: Label 'DEPARTMENT:';
        BRANCH_Caption_Control1000000334Lbl: Label 'BRANCH:';
        PAYPOINT_Caption_Control1000000335Lbl: Label 'PAYPOINT:';
        DEPARTMENT_Caption_Control1000000336Lbl: Label 'DEPARTMENT:';
        BRANCH_Caption_Control1000000340Lbl: Label 'BRANCH:';
        PAYPOINT_Caption_Control1000000341Lbl: Label 'PAYPOINT:';
        DEPARTMENT_Caption_Control1000000342Lbl: Label 'DEPARTMENT:';
        UserSetup: Record "User Setup";

    procedure GetTaxBracket(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
    end;

    procedure GetPayPeriod()
    begin
    end;

    procedure GetTaxBracket1(var TaxableAmount: Decimal)
    var
        TaxTable: Record BracketsX;
        TotalTax: Decimal;
        Tax: Decimal;
        EndTax: Boolean;
    begin
    end;

    procedure CoinageAnalysis(var NetPay: Decimal; var ColNo: Integer)
    var
        Index: Integer;
        Intex: Integer;
    begin
    end;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin

          HRsetup.GET;
          IF HRsetup."Payroll Rounding Precision"=0 THEN
             ERROR('You must specify the rounding precision under HR setup');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Nearest THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'=');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Up THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'>');

        IF HRsetup."Payroll Rounding Type"=HRsetup."Payroll Rounding Type"::Down THEN
          PayrollRounding:=ROUND(Amount,HRsetup."Payroll Rounding Precision",'<');
    end;

    procedure ChckRound(var AmtText: Text[30]) ChckRound: Text[30]
    var
        LenthOfText: Integer;
        DecimalPos: Integer;
        AmtWithoutDec: Text[30];
        DecimalAmt: Text[30];
        Decimalstrlen: Integer;
    begin
        LenthOfText:=STRLEN(AmtText);
        DecimalPos:=STRPOS(AmtText,'.');
        IF DecimalPos=0 THEN BEGIN
         AmtWithoutDec:=AmtText;
         DecimalAmt:='.00';
        END ELSE BEGIN
         AmtWithoutDec:=COPYSTR(AmtText,1,DecimalPos-1);
         DecimalAmt:=COPYSTR(AmtText,DecimalPos+1,2);
         Decimalstrlen:=STRLEN(DecimalAmt);
        IF Decimalstrlen<2 THEN BEGIN
          DecimalAmt:='.' +DecimalAmt+'0';
         END ELSE
          DecimalAmt:='.' +DecimalAmt
        END;
        ChckRound:=AmtWithoutDec+DecimalAmt;
    end;

    trigger OnPreReport()
    begin
          PayPeriodtext:=Employee.GETFILTER("Pay Period Filter");
          EVALUATE(PayrollMonth,FORMAT(PayPeriodtext));
          PayrollMonthText:=FORMAT(PayrollMonth,1,4);

          IF PayPeriodtext='' THEN
          ERROR('Pay period must be specified for this report');
          CoRec.GET;
          CoName:=CoRec.Name;
          EVALUATE(DateSpecified,FORMAT(PayPeriodtext));


         UserSetup.GET(USERID);

        IF UserSetup."Payroll View"=FALSE THEN

        ERROR('You do not have sufficient rights to view payroll!Please contact system administrator.');
    end;
}
