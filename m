Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040607;
	b=q52zrtIPQW2wabDRPMNOWtMSMB28pif4D+/NhHk48s5a8Kb5lKkzqDqcJ6auaA3Z8KFw
	 v+T/4ffcoxXObVw54AmNTPdPrqj4auGDR1GL/Wd0d2wxZS6hv0tfB14UMNF+jTpWf6V3z
	 Tp8CO5EfbG0E4tYIPKxWNOFIwDVKIFvjtoHJRWgTu+ZAy9XLa90nWUnxCDu5PqJSaPBBV
	 NiKVhgS1mUymL8v6ubrYA9YLuO0kQu5bt5IzIT4pORh87iVkgdKM3zbizaBpbJLqJGu9Z
	 OwHmpLM+pf6mTmYj6ce1jueRrWVJOpaa3Kxhhwnv3+YkoQTqwkpDHdq3thaezba2k4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
	b=iG5yfhQUFqsZuqcww8zuISCjJLiBR0xHvPbY3IIPkATXeJqgyuV4f7y0U4KIMj7Ws33T
	 ujrBjajPC8ISuDx4jJSLTkCqtp6Nm0z/euJUIr8DJmTqUYB7KVIVtpWL1KyWsOUZxkpue
	 b+GXDe93gMMUnUdIfGg1zIVPOqqwgjGwP0u6YJzpXUGc0rgNOBTzD5DBM2il8q2kh0iga
	 KQ0KPX6Ob4wHX1xeHF0AUywgd99mvxNR82mIuClrLYKFz/ruO0ZkiugECzJXJsrwz06cB
	 DBGRxkihpUUpF7zGtkbK08L1i0ZflT8WjLKgGTuNiqamCvwANtM3nVd+4A4ettJL5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aoJkQ8Qo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNvByx7J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EF7606A32E
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EF7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aoJkQ8Qo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNvByx7J
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4XVD3431512
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5
	tvOqapNA=; b=aoJkQ8QoP9szV9z4G3OR175zNkfYyVRPXG8burNuAiAhw2UR7dg
	drjv7MrCqRB0gbnFLMAU66kEfIxTfEkAZwnPjBf7N6tT8jRTOHIDP/+k6Yd352Kb
	pEKjKGwYY2KSnXYCXHoLr/aH5TcrMu3wKmeU+09YzTtIfRo4P6t2Vl0dv3wedfa3
	8HlGvTdn4/ZYwFBUOOq/7/MKTupT/NXa0hoGdqcG1JhD0iPNQbC1SvGWMbpilvaY
	CZBd/i7ijtqOnHgPeTEwxTf1oevsVFh4qdRRXQNThDjxUa/49I5d7cIS6NMnW+CQ
	5/Nfv9iKuyL/sdussLFAPB5XfwKAFKILG/Q==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyg86h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:10:06 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57489477aabso9777140b6e.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 04:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040605; x=1796645405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=aNvByx7JIAdS5BPVpzntiljmy7NIptyn2wm4FmcuobueejR5xjEn1YKvMlj2Hni6me
         KOd6EvQD8roRAFHzCPUOWXF+3GiHi/tas1QC4YPJb9Q0Wk+j8l7rk7TGUHZpzV2EAaQi
         MSVKyL8sYUrtxENWhvsVlhiJ/f0Y+p1HPgGqnInVtzDM+KIxnSsGh8cxKhe1dwzRinpO
         l+8wvevr7r+gYrd/Wd08ikncb/3me9h9hKXv0FHJ0Z+pGmKwi+odPnSaZs0ACAiZOaGg
         M6t4FozpctTH/EmwusYGbXPYdVBgPort53pCxPxnf03/Gp8tH6efAPxYZuI2WEgjg/4B
         fNtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040605; x=1796645405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=IluDs7Li8yNpY0bGz7JgZL1fNSrEC9Tq0L9mNXUzgdaGPnqYx3fWKZmNXcqWgk4s0t
         6AnlfDgaLHnCj6niEFbmQ1fzVyv1TdvwHO1H65KtJg6aUXAq5suFOHVho43JZIpCOUxM
         +FEMcKnXqpMASWzSWmitUuhwISW3ueJEUo4Sqy2XO284OKjGKfCfaJJQBpgfTcE/YmEA
         yxvlYIrWQhvd7foCg38+2VEZwZxN5oNX/tjHZb8KF6acWA7bbDbeNs6UH+49HLHFRuGA
         G0HqVlahkMbUNr1v6tycjyMJhUaqzabW8KOiTSrZbfPSykKoZB/OhOtoYfLfMlOOpG18
         Rm5Q==
X-Forwarded-Encrypted: i=1; AL+hErHLse3k4r+1uxLlDhRKWUkBFy81+pNgPWaZwJSiCo2FiWssMJllVzn5ZEA3weGcW5YLovUAN2qN7pvfxzmlEqeJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/KTcOdXUM8r0ljxlH4UqfUoPpN+woKtXAGMkR9o9uJ21rAnE93
	3lJVOkEr7NIXafvEycm4Pjkd4QN1d3a9VJz1TG3GMMWRCuKVJQAxRmgRBRiWudaYbsepGOnbV79
	bbj0MtXfa//kps2v1MBrtVLqp3/NuSDC3uyN36RG7ypLwRo/duGdSUn5Pl759wNt8hR1/urNO
X-Gm-Gg: AZFdTZe8XbkaIy0v/EYqkpb5M+soUzfa5kyHd0BQVCCUu1Hzve7VRIVjkA2jrT5eQdU
	n3I06KZo7R9AQKhY/fClW7f2wgVDoOTcuMTs+eVRSsudvqXg+vgR8HnvbmPrwxGfLTqiVjoWSDp
	Fy2xqP0PUW5ck85ZqexjQzo80+h2P8nDSA7ApBrbE/7B3gPMUOVt2yMZgyT0brZlX5xxlDJzKXP
	9chC5fhSm2sCZSKxev9ALnHWAS65c1jDPfbjqFAVHvL7G8i/J/bzHq0bRdFOuxEnMgzwb7W8o+K
	hTDihig9HjtKmVOjraVydC5ilbvgb6z537gQSF2J1Z5L3a+JZcId9CpIXeU5oJB88i7lzFPeifH
	tz1cA03NZHxpApiWGL9kDp8ohPQS+BtGvHZOTKW8vNF724UMC1fndGDTTSLeqwdFvImHsMOgFZ8
	gZqEAeZuvMbUYUvRhZcipIfw9qjF5AyFgDXkOfsA==
X-Received: by 2002:a05:6808:1910:b0:573:4714:5d7c with SMTP id 5614622812f47-57a0ad2a864mr35302807b6e.66.1796040605513;
        Mon, 30 Nov 2026 04:10:05 -0800 (PST)
X-Received: by 2002:a05:6808:1910:b0:573:4714:5d7c with SMTP id 5614622812f47-57a0ad2a864mr35302787b6e.66.1796040605092;
        Mon, 30 Nov 2026 04:10:05 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm24799602b6e.1.2026.11.30.04.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:10:04 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: rishabhb@codeaurora.org, sidgup@codeaurora.org, elder@kernel.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in qcom_ssr_get_subsys()
Date: Mon, 30 Nov 2026 04:10:01 -0800
Message-Id: <20261130121001.799528-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXzE1roMiPElSZ
 vmhyIyd929ZuEm5KMe6MEi/koibyUxqUsiwHvUzf0AhqqWJQ3Dkf3+GbiiVIUWG8BQAN/Gh68/N
 t0d0Ay3OY/JZR6JpsmbbigPmtMyz2W+4idCftw9lMAFyoaKe8j5RDfwbGHBjDNeREud3ln9xlY7
 H2+rlDqjjNmbBlAkWa0WYdKT5OjbJsm11Wzz2E5RAQ3JnIpcWhy4c2cUtgpHSMDmMJGn/fA1qNO
 FW6vKRQbZzt3cReUulD0wAig6fmTykz95zbzaXcSHfqJ1J9Fvyn6miAbnktyJLJ+D8/Y/i8hKHr
 pljQfktJJgRHLRHo/CVPXchCNtYlc03srSW7IT1xpNiwoWYwYGc85ljSsFsfvaWON0xRPrx2UB8
 qjs71p5a/6DmKTcj2rrn3sIe1kwoQFXr0D0AjTeayFQiiKxwH4lEdVt9csxCTdOpOen4Fpn2Fhb
 C3ClVj1SJ4usGd9EO4A==
X-Proofpoint-ORIG-GUID: keUwPtk2WwaBM7ohpZuOHZKjf18Z4Cn3
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d679e cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pnWX2HopPRZ6bC8kK5EA:9 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX/rKISJsxQHAZ
 AyjOKYZVRezFEV4nCUjocYob8DdHUFpD4B9aFlEUtxtNW4zwQY8R2hooyzk/S5T+EpIhO0BplaP
 T4jMo4uXf6i2b8ziL1q01aAbjrEoZ20=
X-Proofpoint-GUID: keUwPtk2WwaBM7ohpZuOHZKjf18Z4Cn3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
without checking it. On allocation failure the new subsystem is still
added to the global list with a NULL name, and the next lookup does
strcmp(info->name, name) on it and crashes.

Free the entry and return -ENOMEM when the name can't be duplicated.

Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..2bea0c3a61a7 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
 		goto out;
 	}
 	info->name = kstrdup_const(name, GFP_KERNEL);
+	if (!info->name) {
+		kfree(info);
+		info = ERR_PTR(-ENOMEM);
+		goto out;
+	}
 	srcu_init_notifier_head(&info->notifier_list);
 
 	/* Add to global notification list */
-- 
2.34.1

