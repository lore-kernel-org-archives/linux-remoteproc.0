Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361213;
	b=w2EkuGb6B6r7K/bESRzAwcHMF7sgOUT1s/3ALhz9wgOX9BDrcX/B+vu/eNoy2znfSNJV
	 IKUdjSq1g6kyLu05lk0xRWgouBH/lAEqerRPZvV2OE7DsoR8sZifTzh4mNzPsQhPewg8u
	 6mUQVq4GbbquZBNAUobI7bnapzOJ1ol62w70KGqpQHgDCscHdoJN/+N0y7N4smNUe8+Cu
	 ZZFAABN/XMLsLssYKywk3Gr1W18pqKqh363ASpLh/7DX4QQEvdTpmn3HL0vs4+O51Fiu3
	 fSRCIT5Jx/ws+TPvSOb1RtefwQVIFMThMSKepVTagmhANcrx5uP9W3LcERGTFMTcRwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
	b=4FixIMIx9OsdXc+Sh9lHW1ykqniEnOlD2h/DfIRaoMLCkbhXht4yHo0JConbWMikP+A5
	 b2xwYQp4uUTMsd9EPe6HmKnCtX4h06eWNMm5JZnkF/OqRlKR1vAS/z0kT8ZEdYE8YUnDL
	 QuQc4vbETebv92op6DdhDlGECdM5dDugKf0fxmPhWKkmj10rjOIHMSd/MdN39+vFvjkD2
	 1FoH9kStm6exQDHpEEghPLNCTV4PiM0KHJDCbNclfOe3spkJ2mQsPgA5modDfp9118WuI
	 cacuPoQCy/PM7WoWY07a6Z+eqI8FoOLpwV7quvhVEQWeSZ9d4MqHHvxBXOVyzyHo9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC34606A320
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC34606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7w7LL478439
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=; b=enmRjpOnplOrCu2P
	bs7PeR842qocWo3fGyKWn+GF0qmC40SwPfS8Uw9nuAbhxF9cB1inaEsk7ADjo5nc
	gleXcE/o7UE7P0r8JNt/QZNDJFVm8SY1stElcIOmIPqxKGGN6MfUmB8Ql0CZDu+g
	e55hYbCaEsurVCyK1K1+fipwFuVS2eFHdSFRHKspXoA2Kiy94KGwAL3kvf5NnFCV
	7tfHhsJvQsrbNTlKX+wF8WFfz2xaytN4fwI/UsjIb+/KFD/3pB6ZO0uH5092opwG
	UrkG2Dd3QzByPjNHRzPNnWLyHyHDqp0EsZzJx6yUnXMd/HovyOLWGTHLim/sUN07
	7LUMtg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39faafg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso686425385a.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361211; x=1798966011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=CoYH3WhtQDeRbEhOXX82V6vNgTOcxyYtjMhCNpgsTelYcZC6G2YutiIRc3JRnmVJ0p
         BdqwnyXuHPg7XrS2VyrqryesF6RG8gL76vvvOvG1gFtO6GzUnpEzaaI3GG3H0rcRiKYU
         m418qP6aOlijsq5vhnl6LpbfMWjoRujie0W/mq38qa+w23Ysz9PvSJ7NJJpN8vZGG+yb
         IJjknbUpGfZWjvLx5o6knEPQ72Lo4AOlGL530gA0x/SRkYcqvEjWVyVLZ75Hw9hnI7zx
         NH90k5lrzo2FXrmOehnxm+7Pwwt1AdlTo+v4zGBWeFKfb9oIHhqAwqKbvgDwKTG+5gHR
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361211; x=1798966011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=Vef30e2yaE05XLu4cnEtWEva9EGz5BiUXNL7TcNK9atEvvu3DkuF0RUGq27xZ/ehOC
         wt9ROEuCEf/jynjTs/zqvqEvyFl5GRdiVcELhCEZZU4JjP2NVZ6H+3ibSyxf3N/o/1D1
         AUm3OteFL5ybMv87PNC3YCp2L0KNA0AcM5nDiCyAgOf5t1pFxpELRE8lwOVljt1V0z2w
         IgL9+oNXDPAXTsAfPEHrsQfYs3X2sLFekxhctBlOVi84MGk3GxB0hn1a8pjf0Chx2/yJ
         Erpqm7V0KneetOy24+0j1B241K47cWK0bsc5iFvroIRc1sN+U3eY+Hz+l98rUmq133Zn
         IhgA==
X-Forwarded-Encrypted: i=1; AL+hErEIqp8fogB+i58BgPWfIl6Ha7Qgk6VR7+L2qiIsfTEHFe2Vhusz2iE9HsDA/HpRIdCGi9b8vPRTKbx7wr0rpica@vger.kernel.org
X-Gm-Message-State: AB4q+uHOKM52kNvT93YdkoyrxG8KQhsJUOly440tIf58SwdZX1A9Xf/a
	IBzlisxjmjEWyL6a3KxEj3GiOLHk7x45GuZLP3Nm8Aep7Vp03zxgjrz/h6wqgw1NbFm7yiQN2uI
	xtcw5K1OcX43Z5Hal2Oiwt8WUobklJbP41371vMmbJZkxtlklHhB8hXnZHRcAdPK35rRjdX+V
X-Gm-Gg: AZFdTZdokc7Ksh+lOhqO2CpIbbcCjlHH9QM1M1lsHisYtKf+sxSa67eIhHHf3L06qW6
	huTM4S/OaM9mftH0Lh6vVZkbbBcBTIk3FvrTXgaEM9LWiVCTNfBTKPg8lHDfMdJxpLxarnZ3Kkq
	Qz0M8zJwEOttSE+soRHHPV1oZE/FxhWfFux1wCspEuTieHHSZGwQzQMssdCX9ZlO6dn/IM6H24e
	ojjEKDle4HTQQ0OCgDrKP2vrtjzEcwLyvqnTIstbgp7rbg3wAynrAA/c1A1T+yimx4T4Mmpsttq
	O+XVHeeEPIiM1W3AnSr9haxd+a8mfa2XL71ULBcPk5XE/gmKDfoUVeaPTA0sb8gYRWslwY6bEc5
	l3QQzs/zFNfXi+hgVUG0x4qedWJcO7AEK+vjavumMCkzVfDFmUVCFKMwkzvAUgsEX37kvy6aTDB
	ujJ4fSAhubwR7A2rhnRHf7mOp/lngQ5lgSEQP6c7716/28l3xgP687UaojrXQP5jXbQX8zLrC+
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011561485a.10.1798361211160;
        Sun, 27 Dec 2026 00:46:51 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011559585a.10.1798361210646;
        Sun, 27 Dec 2026 00:46:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:31 +0200
Subject: [PATCH 1/5] clk: qcom: branch: Increase the halt check timeout
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-imu-clk-v1-1-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wy80D1jvUd0fBNBE13lO2p5+Sihs1I3BVB9ldWILTUs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBr+Pqwx8tCSWDpwVduMpp/6tfASTPgB5fJE
 n8qSb+InoCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQawAKCRCLPIo+Aiko
 1SdAB/0ebKEDhfgbnOy4a7RjF6VP+2+JTEGa609cHk3/3qtebKUGW4QMK9gRCUgZNLaZjWGTAgo
 iqQ/YmvorgzzDW+pRoK7qACEAejwoJhQ5i7O7nfgwcOV5VnC7ZLIivkgWWm+C0fM4BwcVcRRHgg
 zwydQlL9jHBddFIEqxKWtE7Instwoe9PUJuc+FNgd4j1JD3OoKEcbFVxG4V7GXWPfPbk/7XgjcT
 FF6wZYgu0i4DGV63K1zUFcFN78T8XRltPeV/o22zJs/N/4bNQUb9dtcFLBPrV18ecPYKEE3c8t2
 tXOx48iYcvXXtFVvrKhngCz86mIYITlcySBN0aDjpITSZy+p
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: e8iPPdJPBsxrJaowaE0XvdnGoH6nnUO0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX2tHBaItcX9cF
 S9iiCpTEr8kUpEMGJU+PdeDf19wEJnh3I2YuUH4Xb9xd+snij8iazq1eEOu3Xa2eNAEdol6X960
 8cs5a+1+DtSzV2GX2tAherZdtwJW8AAKan2qR/9y5/rOF/1Cn17u/jNUxfjuMzAMOahbjamAZmR
 qnxQA4RnSKAeph8ozS7N5mdi68yREJJrArkcOj/OFXwn+mpEoMhpjJdkuB+VzaYjxWuFbcYpbz/
 RM42dyu7Q8VZyUBxYyOq4i9P+BwXbcuh9qBIoLT+37iyQMsx4fs20s/dWOTiatW/O9wVzLRyW7o
 Kn+3NHLX17FIp0GIHEcRz+zLTGRxmP2Y/MUxyNsAQLslgAKQWAxhCZxCkZSWMstBiRxuWSxA73t
 Gl4iMkavpbALnD2UgOW0FJifxfg3PCRvM2qIJmgSYxyWAmcaMgvhfsvUaQwCc8H2ZTBo1J9uen7
 L+CRyLe1zdCrU8TWXUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXw/GYSEEj1cTf
 d8cZIJmS9lt5DufwWWeTW+X3fSrj/1lYpz2nH8kC4QBT8pINIfzP+B57On1PF7YUfyLZTIN85fw
 0Vj1tV1DAyBVnoe3yREVBDhWJMyuLbQ=
X-Proofpoint-ORIG-GUID: e8iPPdJPBsxrJaowaE0XvdnGoH6nnUO0
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b30d07c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=heN_JOt2asBP3dJDPmQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

Enabling a branch fed from a slow clock can time out. GCC_GP1_CLK
running from the 32 kHz sleep clock on SDM845 takes up to ~210 us to
report being on, while clk_branch_wait() gives up after 200 us.

Increase the timeout to 500 us. The downstream msm-3.4 kernel made the
same change in commit 20ca9d193bec ("msm: clock-local2: Increase branch
and rcg timeouts"), noting that the switching time depends on the clock
frequencies.

Fixes: 6e0ad1b6c1c9 ("clk: qcom: Add support for branches/gate clocks")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-branch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-branch.c b/drivers/clk/qcom/clk-branch.c
index 444e7d8648d4..acca7a3be835 100644
--- a/drivers/clk/qcom/clk-branch.c
+++ b/drivers/clk/qcom/clk-branch.c
@@ -77,7 +77,7 @@ static int clk_branch_wait(const struct clk_branch *br, bool enabling,
 	} else if (br->halt_check == BRANCH_HALT_ENABLE ||
 		   br->halt_check == BRANCH_HALT ||
 		   (enabling && voted)) {
-		int count = 200;
+		int count = 500;
 
 		while (count-- > 0) {
 			if (check_halt(br, enabling))

-- 
2.47.3

