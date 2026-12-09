Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844321;
	b=1vJKWUqGxtaNHXFZL/NgNiyCz4TrS/v8IdgYSjqTylR8P+INhHXvL/OvMwUhX8MuIkmL
	 Qu3EIEaLsDehIJzGIDUM83hjvqHImt50zpZTaVIAmNUmaQgSoqzHcHnFLM7CV+RmgeY/6
	 QgQRMjU1Ep7DamktmB5a46+KuKnDNgqIqstZE6Tl4E6BlCZx3dVH0gXmreEcv/YoQ5zBs
	 NgxgcLynRgJS6a6brdVf5FdV6a8nc69IGgxwFePDh44HqdnwXgvubd926DrgMFWw5Qsm6
	 G0eKtmToTUoMhyIchCim2b3dzGyP18MNBYKrzywZN8LfZsrTQHBPjvLFrFLskRQHvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
	b=qMxAjSMqz0bdqxM0HLlGF/FFQfpWA3iOt9wK8kZTo0Sug+W79rT/dZNoF7mye/OsCOS5
	 FvrjUlKvqVEEj74/RgQrOdYAcDBT9HSci5yB+zop8tcZ7e2yn2Tzqrrje4unD7Qt7bdlP
	 FVTRovJxSM8jwBvFU7udVx2DLUFv5BpoxoUs9kz94lf6GUkmMi1+1iWA7ma/pcXz2f0LR
	 OVNjiBILQB7MaPuy11xhvOmOI02GlMHQC1Mnt5PWTsVi7A72EqFZzaCFA3e090+rDP1NM
	 0Q/1/WVgBX5ysD/rGq2V2IY4iccRcv6mZMrNXs3XKP563ByeftEoGBsRwYPQI/N3cGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1K7+mom;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F539606A325
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F539606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1K7+mom
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FYVbn1098621
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RL9ykVM85/x
	p8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=; b=iNJVaI5dwrg874I9g0X1fGaVZPJ
	edDtKGa2iQC3xoG/USuinATy6g0t+eSiM8jOC84rubPstRkiwJ7Y9B9p91Gpa2W2
	Se8lK1xdPogdqEyWBWFKlFBgdzW+9pWpzvlqyjqv5mOAmSu0Azvnf3qEekep3R+H
	vASttRZokf3hBgz6g1dxl1oNa5lWvpj9pUNcKQahvt/VVq7SPEGKDM+UWslnLnun
	TXZviL5dyJGnkcr/FZFDL3hCBhR8IMYKKsCmQCa0PB34DlSs0PnndP7NuT2a725C
	4YNq6KY0faCMg60xwHK9g36EGrb9P3goFImA/jDakpiwfmYcHSCc7TcSMJQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr9e8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:25:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1218546a91.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844320; x=1797449120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=P1K7+momXCnTgsCobrlFAFwjishR4nm1vIa3s9i+zD4yK/AvxBhaCYkEY8CLHpONYS
         gZ27Ef4oTWtM2YD9cIHPLQU8uGkW8d8m1ZBkyrMQftkuz/P+uTki/oslip3627CrI28e
         xi+gJXuXfzOiT1B0ECqadoSInbUqfjjMXxbOMpbLAUj9HMO7tDAq08tHgJtFivb0Fzbe
         DU3mWDOZvVd0rkpU27uO3EcFQHscYq7tzDh1cDfVj44zKA9d8Enh5n7OSJ7z7N0YfSA+
         ybuef66yavjxbUIvrOpuUqLPMigDLPe80r+SXufrJP/82KWxpEtEnE+tgrUYW0EfY4wO
         Omag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844320; x=1797449120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=vpu7X4uzY8bWp3wd1J07a22zBGwPBNtjsC6vsZ/6mFfzlCH2YIXTFTdKTPnt0CLr6b
         7LpTL9OTCQNANcXSawKGzjmZipGxP8/Zv190EjIiyzkZqHjq1X8QpAzSrwzczpNL9ota
         KNkN76Ly2zZ0rwwtWx9VIhn/xvGN64dJaSQywrmF5jD5dmDRI3MtYSC3j/ajfKtPaVHJ
         CRbj0WVd92NhuMoE9OCPaG4It52IPvN0LWYX1RlGMMJHyFoH3J1vjaNAE7QvcmaZ2VbH
         M3CSStg+FcuL8N8jz8tzN8wzzcosCo4F8y/JShXPujpnzrzeINyjWrHoGUR610xV7c/x
         fBUQ==
X-Forwarded-Encrypted: i=1; AL+hErEosKQNx28S/kFNH0WILOXU7yEqRG3dyw4Hv1+xqpBoFb4HGnT0Mj4T09Oh/tMwErrrAadJlBe5zivEN4/YWujY@vger.kernel.org
X-Gm-Message-State: AB4q+uHDrEVImxjiO1dUQK6ZS6dr0XFOqDOVThHO9Fk4d+B7jjntlS57
	A8AlrQwd3RkbkQ2e2CIOqrJSmq70fvRHKKXMk+77tuOfxSTwnflP41e2/O8BQJEjg42vso9jPUS
	SmeSoaVHm0oFKRVeb4oKPNnrPWxOcy7pCWnCHSgmNT2JFqcbylaDEIHj1WKXB1SoB6pKtGubG
X-Gm-Gg: AZFdTZdYJtbLi4OPhlEIWK6FUE2EQpUotAUDS9M7JkjH3OND7tjY37WGznfEIy10+xG
	TyXMTTrl6NVXS6JDzS7al0ozPjRRx/yecIWjru7jj8k7vHrJ/oK4xUdZcb5xbPCZKgbeIUYiRlZ
	PRmsyRnelwVGQei4MB2byKFKQ8RpQKZH8/+s0jhOBQq0r19NWloZkyZZPuHbJzKkOlLf+iu5pq9
	6SH0gpw5yE05lVimubpFG/Kkjl9LTL863rm4rPRSLVCTgtd/tkLtGNuBj03zhe1aEmleA4eARfo
	F9JCrGx5cUcF5W1BDSKX1ZMhKSGWlewq5JSmGfpv3Xo4snP0/ih1k2Y+RrRVOY3Ew1Iia75u3yG
	rhIxOCBJy/N+hTDmNZJdmWOePcP5NxrOcRQruDklZAcQqR1EWyBQ7k6KF3iZHxfBBZUXnNGxCB+
	Zp
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561772a91.42.1796844319434;
        Wed, 09 Dec 2026 11:25:19 -0800 (PST)
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561720a91.42.1796844318829;
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
Date: Thu, 10 Dec 2026 00:54:43 +0530
Message-ID: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: QmyeQlDtrkApYlVmr_-ZFleUjQPVpbxm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2neHCZaILRWd
 mgB/Cm8kE1Tx/3GLmGQf4jrcSg7mV19U688GbA2rqysaERef/eqHz/Nv+zP+R8hUEkS11gNMSvJ
 qZQL2eEOSTWh5CJvedd7vRgmNTyoPFk=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19ab20 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=A8JJMgtFIkyHT4jqAlUA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: QmyeQlDtrkApYlVmr_-ZFleUjQPVpbxm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXyrychUnSnFco
 UaWx1N5oBx2q3YF066ga3FRTP9Cc7h+/W1p9pCIJc8RXaJ72fSj90BQaRjDEGUm+oQtiIfM8cZv
 53ZCIc9BXe9whnjad+HjJeTR6/RXLuixm2befaR5h/7YwJk6YJNZxTfN8ZZ8/u3nQyVJgKg3LSs
 zaNuuy57A8tSdTGxETRdiM1ER+zcpxxKIWpS+Fr3Y0NT2tyM1JAv1vl4aP9Ujo3w5Oy1O7vhKo7
 9u/kjv0v/QYL8HIyenQmI40M9+5Uol5U+5GedCIg6+j/K5tfQy/YdqA3msJcHrMrZ6/WR+sl9dg
 9pondqIUrOd9tVMG9vSWDg5cGSHw2Pa7hXE0Q4LUoCq/8YiIzgRygBMnCEfFdVVSZeEd0q7B6r5
 xbXawTX8o91CmiMj2+vjA/7G+6hzaVIv/k1x/5Or/cWuhf0aghSxu8WVxJs+0Bxz0/VXK4kjllb
 nK3RWZ5TNHkL6+nEiDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

devm_qcom_pas_context_alloc() allocates and initializes a struct
qcom_pas_context using devres.  Several callers, however, either live
entirely on the stack (short-lived helper functions) or embed the
context in a larger structure that is already managed by other means.
Forcing those callers through the devm allocation path is wasteful and,
in the case of functions called on every power cycle, causes a devres
entry to accumulate on every invocation.

Add qcom_pas_context_init() that initializes a caller-supplied struct
qcom_pas_context in place using memset + field assignment, with no
allocation at all.  Rework devm_qcom_pas_context_alloc() to delegate
to qcom_pas_context_init() after the kzalloc, so both helpers share
the same initialization logic.

Update the kernel-doc for qcom_mdt_pas_load() to reflect that the PAS
context may now be initialized by either qcom_pas_context_init() or
devm_qcom_pas_context_alloc().

Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 26 ++++++++++++++++++++++----
 drivers/soc/qcom/mdt_loader.c          |  4 ++--
 include/linux/firmware/qcom/qcom_pas.h |  2 ++
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 567b8e64ffd6..7fb3eae7cedd 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -14,6 +14,27 @@
 
 static struct qcom_pas_ops *ops_ptr;
 
+/**
+ * qcom_pas_context_init() - Initialize a peripheral authentication service
+ *			     context for a given peripheral
+ *
+ * @ctx:	  Caller-provided PAS context to initialize
+ * @dev:	  PAS firmware device
+ * @pas_id:	  peripheral authentication service id
+ * @mem_phys:	  Subsystem reserve memory start address
+ * @mem_size:	  Subsystem reserve memory size
+ */
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size)
+{
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->dev = dev;
+	ctx->pas_id = pas_id;
+	ctx->mem_phys = mem_phys;
+	ctx->mem_size = mem_size;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_context_init);
+
 /**
  * devm_qcom_pas_context_alloc() - Allocate peripheral authentication service
  *				   context for a given peripheral
@@ -39,10 +60,7 @@ struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
-	ctx->dev = dev;
-	ctx->pas_id = pas_id;
-	ctx->mem_phys = mem_phys;
-	ctx->mem_size = mem_size;
+	qcom_pas_context_init(ctx, dev, pas_id, mem_phys, mem_size);
 
 	return ctx;
 }
diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0d55e9e0af3f..c6ec67e1da09 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -476,8 +476,8 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
  * firmware segments (e.g., .bXX files). Authentication of the segments done
  * by a separate call.
  *
- * The PAS context must be initialized using devm_qcom_pas_context_alloc()
- * prior to invoking this function.
+ * The PAS context must be initialized using qcom_pas_context_init() or
+ * devm_qcom_pas_context_alloc() prior to invoking this function.
  *
  * @ctx:        Pointer to the PAS (Peripheral Authentication Service) context
  * @fw:         Firmware object representing the .mdt file
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index 6a5a3860f174..d80aa2b43def 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,8 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 						     u32 pas_id,
 						     phys_addr_t mem_phys,
-- 
2.56.1

