Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844380;
	b=KKE+vLwJmCTifzG4VmgZBgSgn4S6StvcL/t11hMc2gifWuFS3xoJliVlgYHxELLiaE2Z
	 oybaOhgSZ0PJqVGCUELWnAIkjIdfByeuYNMOv3JYCVd+sb8o7RVxN7sZ9rmJqPqW6c6QD
	 tciuln40bsIDjL8UO1r5l1+1gL6N95WkqeYpfOHrzeeRlGJpWF1jM3t6wrXuOs727pIJ1
	 7SEKJR5kemstZNzuLnLAZcyGFEE8eWANrt+Dg7PYmSxob3cTQZRkYbMAtzlDHtnPZHbbn
	 diLjfdqFaUykfjMrm5BkjoIZukrpPaBAncmpWzpcia2ad5L3ONi7JwowrYASAUlOI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
	b=XXgZWj+zelIFWT720dPeDLbhNHpG5e/Yk26PpQbrxRLOsxcYPzvOSXL+Vh7Jv41Ahs0+
	 1Uv4Ux6lXnWkoo6/3uJWzHZus1keA/n5UVp7HqmwI+kR3lsdJGywB3laqvbPCmdwWRTG3
	 zy7SgVJWkWLeRTT0PYgQgsu8Ud7C90WeOoCAjtQtPnH4R+XO4tBuSmazCnepE+YkzRYp/
	 JAbnOfkZpCLDu865TX2V8tiXaJqpz7UpoXwiXx1Fgf/dGot0L1GmlUszkMV5BG0LuvhAU
	 GuJuN3uLHsDAbp1KY4QJX//AitnEa97TCXsYAgjxOLY2YhzhTy9zbhOBZhAecm3JstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IAKhT7mc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuezLgDd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF5F606A323
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF5F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IAKhT7mc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuezLgDd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GWdDp1063573
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:26:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=oR5QqeePKOs
	UJv2rELItWrQEZPCtOmE2QZKBghNtt4g=; b=IAKhT7mcDaanM4mV5IA7CpPaM3B
	m2L9E4yHwcewKl3kKdVb/ehZpFFNy/jMmH/8dNZkjIWE1cQT/UXjOkK6gAxgfgM3
	iDIBQaLUB1+sSKJe8JitB92G7DRU0V5WAxGUmWPlb7zgpjuozAMW/OCK3WG9SHWG
	G1iFleo0ef2HXQ3Tih8kqjWOii7c+16NEwIn/4zSII3C2iKmR/9c8UJ4No60FDOn
	fCcTEgdmy1MBGKndOWt4uTzRXybaa5Vxpq8tBoYsIEQtJ+1VQQxrOmuEA2FpbmuF
	jBco/duqKKkUOvsK4oAVFUEBRL6NOewJnedQNzjC/rrOAPDjYmNzAt6Sr3Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtdbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:26:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1224591a91.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844377; x=1797449177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
        b=KuezLgDd6FbxkqnbQ2ZB70c2KHzMBa1oElODmWXXf2+5nPO7TqlouFYRl+pjZS4ZCs
         pfx5tvDCXwrKE8zOMURHCin6KgqwobDPRDr5Vwwmlx+7eQ3PaquTExOS+hjywLiUOJQ7
         AyAMmCt8Q2e5MY9IzzEXisiSQMMMnPsQ6PVtevZ9WxTUj3NIjeI30ndoIcqYRcib5tms
         /3qsmbohU/djkNK/MHFttndrp+1fKtHeEljncyfEv5XeB0EI85zEeC+EDPrukSjp1BlH
         BetQyUA1rjnh3/jpYlJKE+YaoF2PCcz00bNOUpz2fzSV6gS0gM0S1Fd+Neq8Ri0U5L2n
         D53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844377; x=1797449177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
        b=cG5YdnVTV0JhTvm4fpVygZlZ8eReRhQfFJG8KZqaaoXSkpKxHuYMgQRn01ZfGy9WfT
         f252cyVbULpu1NqEX04ImTRCJ8LxM8VM7EqOeLtSlt+fXGXlgYUsKy2pRR4E8H41N+Y1
         nqcnZNuEaWoCefucWMIG3yk+Ce9jLgpnHIl4sMsHmGDMujQ4IHXadqRndO6RrLK1jUeD
         e/oXSzuSovgtGOo218pK4xHeh2ub/c+VDyKG9SnfAwhWj6sQEahcMAObqrLPPudB7QNl
         zf7EmxKF/b/nF3Yq8/muSxDBxrJq/L27Yj2+kZpOeS06vNqRDw0sRIml2BuW5lVBu0tY
         1Zng==
X-Forwarded-Encrypted: i=1; AL+hErHrZM3nVTX//Ak+29rCt3QeFv034U4rMQAmIOXf54r7GmJQ2FUK8Lksiwx0tHMC5q5N+bozpc+aFAmGi5rt4JIT@vger.kernel.org
X-Gm-Message-State: AB4q+uEaZLFJHwEE62DgPmwNb3/Wwq9Ddbskj/xlHV2Wp7At4yUrprPZ
	X8Nx/upyQnK37r1tdBfYO/JZuYCZFjEF8F7H+Hr9sykeD/RpO+91VJTUwBmUZ86B7lmuGuGgfDe
	WlHPL5apHXo7Nj9OtmbdIlZpYcouBB13pg5IyeSwVJIdGdQNfUva7YAx7jwEqqMddxOCbTTGz
X-Gm-Gg: AZFdTZdpEyMyrzmws9jw4NtxFyF/7Q3g+M1h0Xxh/Pw0MebqDLMj/6phuCcXIxJU9Ox
	EjLt4iN0O1b1rm8ujRZI/9oabotWWZSEz5z9bZm+IJU3GEFSIuNM6gk7CNGIMqdbSYqUW0+LHI9
	fTDC//HU2XnZCXmAoWheA/DWNiJVwVGKLxiH89p3Yw9cyHjYxF95GDNrrCEYl5UAJu7qXn73MZZ
	X05s5yuXkQJ91kAFXxZ4zUqeT2u56om4eMLMnIHYRQiL6tJeyjkkS1DfhX5Zgun7QTC08ur4DiD
	urtKhtzA8tBdgG2pEtvs4g23GLZGSwV5mnasNwN7sBNeWQx/f7DLWQ6fCSPUJZBd/T9LDyOldvx
	JvSt4V8VzObPGaw3yma4y9B/zFESg3CIeXZus2Rr2K7ANootBRnCyhWtbkrrHMJvg2+FoLZ2wVV
	0D
X-Received: by 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b86f0eb7fbmr4090354a91.1.1796844376821;
        Wed, 09 Dec 2026 11:26:16 -0800 (PST)
X-Received: by 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b86f0eb7fbmr4090301a91.1.1796844376256;
        Wed, 09 Dec 2026 11:26:16 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:15 -0800 (PST)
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
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 7/9] wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:49 +0530
Message-ID: <20261209192451.2978605-8-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab5a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=tFPd4D2tFowRDCwbfnIA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1PP43HgvHAjZ
 JhQxbfKIJoHxRdukNpOQk+97TjE/oqwXRGckuHS96xP63oQZSM+EY+6zXtcfJ271ANgdp9eZCJh
 Kum3uNRvT7cjbxAhtJa6KXbjNGOFqN4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2LKwBqjniCGh
 XebuKWe2OZQz0N96z9Sx6XtA0GMFI+E7Dl1eU/JsO2u7AjCZrsB21PCQyLxU4p4IgMes/cpMfQC
 h8MVC52X4l5BiA6vtfQa2sZsbaZe9KJFrPfZP1r/QNXnCeVRolxyJzxGZHQIQrptSV2L9Uqct5b
 e0T6AElu3/pN40r3CBAJuVXGec2mrc4V49eQmqjZWpoVrZ5Xib6fKuViuY6kPnA5NA5e6N1xYZd
 tClpFYc/8dd2MuBjLHsmNq7PuHKFMKVonREW8rZ24L6TIBh9Kz4qDxFKpzFXDhPwgspYKVaX+L4
 i/Z0znUO2EO+e6yLyKNAcJAbRPPm+I/M90EOfnY51bpZyYe2vgh8o7yp7c6wJ5/MJFucF6cmeYH
 2goTer5jKsdtGz+TyfS+VWPtDhtG+AgUY2NYCjR9KYvTc67PzSdIb/7VKuj+CMuqnngsBL7wGM2
 kcB5dE2RRDqV6H28+1A==
X-Proofpoint-ORIG-GUID: UjvIXIeGqcbe6pn4kAQkUw60Ad89GRHW
X-Proofpoint-GUID: UjvIXIeGqcbe6pn4kAQkUw60Ad89GRHW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

ath12k_ahb_power_up() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace qcom_mdt_load() with qcom_pas_context_init() +
qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset(), using a stack-allocated struct
qcom_pas_context in ath12k_ahb_power_up(). The non-scm_auth path
retains qcom_mdt_load_no_init() with the caller-provided mem_region.

Apply the same pattern to ath12k_ahb_load_auth_shared_fw() for
consistency.

Acked-by: Jeff Johnson <jjohnson@kernel.org>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/ahb.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..75d3141f968f 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -418,6 +418,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	struct ath12k_ahb_rproc_info *rproc_info = ab_ahb->rproc_info;
 	char fw_name[ATH12K_USERPD_FW_NAME_LEN];
 	char fw2_name[ATH12K_USERPD_FW_NAME_LEN];
+	struct qcom_pas_context ctx;
 	struct device *dev = ab->dev;
 	const struct firmware *fw, *fw2;
 	unsigned long time_left;
@@ -451,14 +452,15 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 		ATH12K_AHB_UPD_SWID;
 
 	/* Load FW image to a reserved memory location */
-	if (ab_ahb->scm_auth_enabled)
-		ret = qcom_mdt_load(dev, fw, fw_name, pasid, rproc_info->mem_region,
-				    rproc_info->mem_phys, rproc_info->mem_size,
-				    NULL);
-	else
+	if (ab_ahb->scm_auth_enabled) {
+		qcom_pas_context_init(&ctx, dev, pasid,
+				      rproc_info->mem_phys, rproc_info->mem_size);
+		ret = qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
+	} else {
 		ret = qcom_mdt_load_no_init(dev, fw, fw_name, rproc_info->mem_region,
 					    rproc_info->mem_phys, rproc_info->mem_size,
 					    NULL);
+	}
 	if (ret) {
 		ath12k_err(ab, "Failed to load MDT segments: %d\n", ret);
 		goto err_fw;
@@ -492,7 +494,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 
 	if (ab_ahb->scm_auth_enabled) {
 		/* Authenticate FW image using peripheral ID */
-		ret = qcom_pas_auth_and_reset(pasid);
+		ret = qcom_pas_prepare_and_auth_reset(&ctx);
 		if (ret) {
 			ath12k_err(ab, "failed to boot the remote processor %d\n", ret);
 			goto err_fw2;
@@ -1056,6 +1058,7 @@ static int ath12k_ahb_load_auth_shared_fw(struct ath12k_base *ab,
 					  struct ath12k_ahb_rproc_info *rproc_info,
 					  const char *fw_name, u32 pasid)
 {
+	struct qcom_pas_context ctx;
 	int ret;
 
 	const struct firmware *fw __free(firmware) = NULL;
@@ -1074,14 +1077,16 @@ static int ath12k_ahb_load_auth_shared_fw(struct ath12k_base *ab,
 	ath12k_dbg(ab, ATH12K_DBG_AHB, "loading firmware %s, size %zd\n", fw_name,
 		   fw->size);
 
-	ret = qcom_mdt_load(ab->dev, fw, fw_name, pasid, rproc_info->mem_region,
-			    rproc_info->mem_phys, rproc_info->mem_size, NULL);
+	qcom_pas_context_init(&ctx, ab->dev, pasid,
+			      rproc_info->mem_phys, rproc_info->mem_size);
+
+	ret = qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
 	if (ret) {
 		ath12k_err(ab, "failed to load RO firmware %s: %d\n", fw_name, ret);
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 	if (ret)
 		ath12k_err(ab, "failed to authenticate and boot shared firmware: %d\n",
 			   ret);
-- 
2.56.1

