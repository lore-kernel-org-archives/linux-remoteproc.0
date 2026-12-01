Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108558;
	b=JW89poC5hNXr5UGZFkdJC/1fRWLS8BBDzv1c64qQXiWtnIMfFGhlEF628tzxkM6dElWP
	 4hy3obkwPXF5WOvshzPAFhmolYIE3aWW7zbvO2d0TCHXGmqo1LeO23LzBZf+Wp5WgVsXx
	 lbyM4mqXFrv92m8XncDgxCFAJ9Wt0jv/ULWhaQCnNKEdz1z1jI9n8Dtnm5+Q6DZY8Yh6e
	 6LWowteoTrW/WWwmBH+FsCnMl32cDpCcZWD/6SU15dm0bQcjPEL9KspTo18I8+4bXbYog
	 tkgWFXGK+WwzeOSur3MEF8agGN5zSVLGW5OhqsUwzyvOOnlWmcuFOonM0+p23sZLVfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PoWZCUUdoMXNIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=;
	b=4+FY05tX53apxhkFdXKoetwUkrpNGMbnT3z8AaXxLuqjN/aqLSVieAJ9RUfWT3Swmb3r
	 JfXcIKYzltCrk8QMVHpGnXLGfSCKHdYoLO3ivLjdU9cY6D/VvqMant3CGjinl3NfZBiC4
	 yQfBti+g5ksSioP81uBid+U7vourYjIPCcgPUAIghQ+0SI8Dqqq8L7fcm2/A3BMkMiO43
	 rq46edLTY/uumFSfsdR93hDdtHAyNRz2Qm6+S6RQI8W+M1qGftLReaX8N7G+YXkE/QzT6
	 LFAldFjZ2k6sy54NCZtu6RAB9HfJ3ojz5R+hOQ2gXi1OUx4Y4N19Z5wkWetNNJc7Zjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ69ZkP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NJ/Hj9GZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEE9606A32F
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 07:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEE9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ69ZkP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJ/Hj9GZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nUv61232527
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 07:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PoWZCUUdoMX
	NIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=; b=SQ69ZkP0nJvzkEMqCc/kyUdm8qs
	RiozdA2+FBxjmhkQryWJro9rGIbjiU7DlXrtyfxcFohAGSejN83FiyJzm+sbBPsL
	Wq+0dkBo5fc65Vj9q+xtKNKEtfe/Tvx13FXZKQi4GpKmi9IgAuJxzwc/fkIVZu15
	HccJAkThm6cObZB5rVli2PQ1b4avbrAgLB7P+zkyih+agPh8vkT0PQyrxWVpljRq
	INZetXEq+UWUo1cziA2xVU2CjFsMX9S69U/GBbXCl0qh8dGus1QVYJhaJn92kkly
	XP2pH+kgErrmcoYbZ6JVNLuWIKDc3jFII4dYddgDp4gXxjw7iz1OnjTMKrg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadg23u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 07:02:37 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso103997125ad.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 23:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108557; x=1796713357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PoWZCUUdoMXNIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=;
        b=NJ/Hj9GZFyo5IuNMe9zWdlJyeRd8+De1QuFCHsi4tc63IcO6oVBQhd5XLVj0EtO7Nu
         2KodsJv1QqNndvzesghp/akt+HBr4JYwm9SPF/Bq1pc86KMFICfiafAv/SuPD7bHprdR
         2GmOgeggtmhUymk9HDEzPOTuJHBwsopwkVazBpeDMcX9vi1fMu7kcLMMrxKS8EvfoiW2
         97ffSwReojCGicjGEcsk41xto7Kp6OOJnlwSWxvcWjfc/9OAKQlCLbeetdOG76h+24fF
         Aeo1iEGHgkOpfFrTOCmBX7xCh9koGy6mFBh/aabuH1FNYHDnEdbuvQn+UhlcHBck1V+G
         OSfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108557; x=1796713357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PoWZCUUdoMXNIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=;
        b=U9d4Gn0SjtpYPfIOKr4Rzyvy5Svb6+/DZspwngRF0kgp2HLnSIHdTZ3B7D2aWKuxG3
         q5guZr3JjNXw9vK+sSbDqu3gGGkod4yOekUAQR470R/VMKCu9mouj/3B2ajVg9LGRr40
         dmfeh0gh82UbWhtPlK7Z3TgWxaNHS5z6QM8+z3ddi8Exk9MvMi9eQgOBhzZZ3MpBHbay
         hTZ9rjwRb/007fqUQpRfYg0bh2gHEkosMwQUPqVe859C/xBfWT9wvt48nR3ow5vydViQ
         Z1KWBOen7XR7nIiKLwCqvqmWkGymqdhUiuasGUf8YYByWGBn+J8NEpRWpGUOYFOopTAa
         erDw==
X-Forwarded-Encrypted: i=1; AL+hErGpITcScT31xXxSP8LoedrV4RzbaJYg4O1haa+OhsE936FXvbaW0tzxdOrPs75VHfb0+k4EK68sH53VfAi+JEBn@vger.kernel.org
X-Gm-Message-State: APuU4Z/D0NeSA7TpebKsXqXmxP4Kp+uQkTsnKyEY5wOvkcVx+6yHok4F
	yXtBSs4DQyo3ucx9yUTERSH7OzaCcFhxv6XvYB5H7Kd4Fe2Bvrr5E5/O9pNFavOhhE8wgi1usac
	1T6lEJd/KBAYF/+Q24HqHST1zRHhgmLqjmVkkAhtl/2cWTMtwgyDNsuvAFV6ZaI7t9pmsTCqe
X-Gm-Gg: AZFdTZf1V2VJYfpcVtqk5hXA/gmhdPTi8OPyVTwTc7MYgyuPTx2Fwnp/qK5cTGFOCmj
	yym/tJmbyK/lURzimfToodp/17vG8+BW6muiMFmisDk4T79Vby8rCSQGIh1GxufcDGYHkz9OuGm
	5NGIOdxjNrkkNFKAfBZDxma670OXf2VIaX5zPLtlpgQj6w6ZosQJdQnpVJbFhhRmwyRV6KL68eR
	0wHhrsaw3zijdNWT67sdoCl+caCF7sbcZJ1AftQegGd/bqiUUc8Dx9ubJdNlA+ahL7ji2BhdGt9
	myaDjlZJuAmTWiH2svAWyFH/Ac+Wy1mEXhrCWFFj8nWYlZ7F9aoQnxtLZzx/aKqiabJ7z2qjqu6
	0QnuwJRSRWTqdZ2Bm9JvFwLIDyV51N61Y+tjQpQtRV82vz5brHOUnREQmvQdnBS5E7n18Wb5W31
	mUfGl3wz3EXJFS0AkvcAZxi+AKLGF7+r8n
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr374917795ad.2.1796108556895;
        Mon, 30 Nov 2026 23:02:36 -0800 (PST)
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr374917155ad.2.1796108556125;
        Mon, 30 Nov 2026 23:02:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:35 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 8/8] remoteproc: qcom: pas: Add Nord ADSP1/2 support
Date: Tue,  1 Dec 2026 15:01:37 +0800
Message-ID: <20261201070137.360878-9-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: SNOyIIy4JJokNSvdqIBSJoVnIKmvOXB3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX7KdLvptKMjGC
 TQQJDo1s0XqdhxCruddIiuyJs03XzdtOGU++/X9PvCuag5wLen3JQGL4hSOcFMhvxUiSllpnR5h
 UGmEJ5wrj135bl+6mFYdEC7PuETSjRDr4IsA3aQgRG2SsnwD2kF+NKrH4w+BPOWayEFnYzJ94tI
 dDKuoRVoNL9lGwnF0RKuCFTh/9zxTT7AZLt1dg4LmDaEq8p03iUFZYnbYbZetizFRG9Ttu7mQuh
 px96I9HigZbKNYY91Qs/zLnEWa3ayeB/0Ab7ulouaBqR00aGz5ZHdV6ABxm+Au5HkzNSz/8V/3j
 cLar83tQVZeRYAlCigouOmd6OghcQu5kWoFJu+KM8IS5gNTFnMTIWVkdmcDNo327f0mcAYsrQor
 D0FgoWXO6jqjqTfDSMBZM7KmuF9hrXtJ/Rmw0qVib6lu3P0zwADe9aTGmw8Q1VCdKZaqa7FWZxw
 iLK4JafsjHXDM4ktQoA==
X-Proofpoint-ORIG-GUID: SNOyIIy4JJokNSvdqIBSJoVnIKmvOXB3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+OB7V8qDbdcD
 tYERzoRA74MVL2XkvPvA4XSLhw3RgilKmAoNoD0tXADf2sV1t2KNl8rr+GBk0xJH1BUHmIHF6Kt
 8AcAjyOvmRo3xjGS5LKyZ+kRF6IzUdI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e710d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Dr_-Pw0JGRIdcvR2_SYA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026

Add support for the additional Hexagon ADSP cores on Nord, adsp1 and
adsp2, which sit alongside the existing adsp0 in HPASS.

The three form a cluster: TZ programs the resources they share while
booting adsp0's image, so adsp0 has to boot first and none of the three
can be stopped while another still runs. Point all three descriptors at
a common cluster descriptor, marking adsp0 as the owner, which is what
the cluster sequencing and coupled-stop code keys off.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 3f6c2c7f2562..32f468e80d7a 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2186,6 +2186,16 @@ static const struct qcom_pas_data milos_cdsp_resource = {
 	.smem_host_id = 5,
 };
 
+/*
+ * Nord's HPASS hosts three QDSP6 instances, ADSP0/1/2, sharing resources that
+ * TZ programs on ADSP0's behalf while booting its image. ADSP0 therefore has
+ * to be booted before its siblings, and none of the three can be stopped while
+ * another is still running.
+ */
+static const struct qcom_pas_cluster_desc nord_hpass_cluster = {
+	.name = "nord-hpass-adsp",
+};
+
 static const struct qcom_pas_data nord_adsp_resource = {
 	.crash_reason_smem = 423,
 	.firmware_name = "adsp.mbn",
@@ -2205,6 +2215,52 @@ static const struct qcom_pas_data nord_adsp_resource = {
 	.sysmon_name = "adsp",
 	.ssctl_id = 0x14,
 	.smem_host_id = 2,
+	.cluster = &nord_hpass_cluster,
+	.cluster_root = true,
+};
+
+static const struct qcom_pas_data nord_adsp1_resource = {
+	.crash_reason_smem = 663,
+	.firmware_name = "adsp1.mbn",
+	.dtb_firmware_name = "adsp1_dtb.mbn",
+	.pas_id = 53,
+	.dtb_pas_id = 55,
+	.minidump_id = 21,
+	.auto_boot = true,
+	.early_boot = true,
+	.proxy_pd_names = (char*[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.load_state = "adsp1",
+	.ssr_name = "lpass1",
+	.sysmon_name = "adsp1",
+	.ssctl_id = 0x1d,
+	.smem_host_id = 66,
+	.cluster = &nord_hpass_cluster,
+};
+
+static const struct qcom_pas_data nord_adsp2_resource = {
+	.crash_reason_smem = 664,
+	.firmware_name = "adsp2.mbn",
+	.dtb_firmware_name = "adsp2_dtb.mbn",
+	.pas_id = 54,
+	.dtb_pas_id = 56,
+	.minidump_id = 22,
+	.auto_boot = true,
+	.early_boot = true,
+	.proxy_pd_names = (char*[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.load_state = "adsp2",
+	.ssr_name = "lpass2",
+	.sysmon_name = "adsp2",
+	.ssctl_id = 0x1e,
+	.smem_host_id = 130,
+	.cluster = &nord_hpass_cluster,
 };
 
 static const struct qcom_pas_data nord_cdsp0_resource = {
@@ -2620,6 +2676,8 @@ static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,msm8998-adsp-pas", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8998-slpi-pas", .data = &msm8996_slpi_resource_init },
 	{ .compatible = "qcom,nord-adsp-pas", .data = &nord_adsp_resource },
+	{ .compatible = "qcom,nord-adsp1-pas", .data = &nord_adsp1_resource },
+	{ .compatible = "qcom,nord-adsp2-pas", .data = &nord_adsp2_resource },
 	{ .compatible = "qcom,nord-cdsp0-pas", .data = &nord_cdsp0_resource },
 	{ .compatible = "qcom,nord-cdsp1-pas", .data = &nord_cdsp1_resource },
 	{ .compatible = "qcom,nord-cdsp2-pas", .data = &nord_cdsp2_resource },
-- 
2.43.0

