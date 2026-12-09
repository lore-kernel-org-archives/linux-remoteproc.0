Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844399;
	b=2xpQDgAEnuwrJlUbGz05IQ1a3U3xIyDoHDYNcstiQGxS6PGh+6qyv4KPjT3LBqXM0Axg
	 mVpeZVNaAxM/U5GZRgkU2n/kxk4FxFRnX1dxdc/uMON9RGKVBHEMMdiIDrSuIwVVYGP8x
	 4q4+N8+d8fuX5mZdZHb1mMX+tuLbCy2DGq1+79BxkAoPMqCY9JRsJBBaog0OlQ53TkBiS
	 rhoC7rteVDKXjnMoQsRpEVY1yGyDBIn8NC+jWyviW+Gog2OechWOC1pSoUsrElRMA86BK
	 QnA5b/yf92laDlhXaFMW1Ufm1TYkLPcTw4QaW5bLI3KbO0VoMK4C9ON+S1ykrT5kgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
	b=EVwizhX5oZs49pPRX4HxGot6ld+T3cL93CjBLxu5TFxbnzoGH8bdz38jQHVdWJeFRXyb
	 EaEcDvhJlTTPofftw9f2JbBslBYaW1XxwW10V/kgneBWSb2uTZNnYU0qle/RKz23Sqkif
	 +o0BOIkDXWuwgerswvnhoPHorCxirEv5UHzoI63M3u9ftoSdDz86a8oJ2unrdivs0mnKP
	 CanZBdv1HOMwOmZtbhzBpd/QmAlQ1wE7UMKuRVkTXZs4wj1W0z+w0R9EfvGAqEImx7qoC
	 hN0jUSLE4XTmfN4PAPdmNw4MMvylsKsupGr5N+6fgMRezJtRDCE5L1/v2s4fwCgvgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phjl0uvu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEwtncLU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFC7606A323
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phjl0uvu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEwtncLU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ImV6P1658948
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zoEQL1NENhh
	Ipvcfl9pANJnCtAsJtq3TQep56LuQZmw=; b=Phjl0uvua66SvXKM9WIfgHIwggk
	wASSgZ0be2JgKeI1rzbwQE8jRlALWWRT1u4hSOTfgdSHZ7ZT+NFNKQnWwnwk/Bfc
	P6bGILCrM1iu6gimTNZiemERub/66/FtskvUG1iLjh6/wU9ydvCtbHALhMnT1k7/
	+vrkibQ+JXRKKbjom1/Jzda6tyYxCiCetuZ68z7obJSvDk0b6iF8CfkpxPkDZcgy
	LCTgQgPxN1V4t3nzQwtgFtxREpDcR0glBnAeAifH4AUim59x9WnYQ2HqYYubH56a
	tVH/KGFJ63FUpsbeN4vN6CR4IKzPHl2QgwxLbB5mlhzkUzQARt+vledbi5w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9gwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:26:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1161980a91.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844396; x=1797449196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
        b=ZEwtncLU9sCzYHmZpKR6G+Vrx/PzlQpS7gSuGq7YRmpqH/9xf7VKC4uJyM5VyAyPar
         t7zahb8Y9DJcTICO6lk5dgFUxikxUBHUYOVdZLNmakwROFOHY7Hw+cMwv2WlF849qYKu
         MeFam/MsOHGYpOIb2Ebkg0HMZrUDt1fM2+ZzLyWMRauEhpkZXnakCCv1+NEsk/uunTAN
         71orVjN+VbKnICwo6mCXsh2hubprkYfoYP7Dwpj2cOLF5XfXUhzqGc7wUJ73roDZd9Ho
         bvsPHxZPPiYGDxVIb5dpyloXNJhv0QfsqxMUNfFwjTIPQnhRUC14ch8OP34QeSc9j1r7
         8fgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844396; x=1797449196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
        b=dy1L8rgD/6hfGdMnzPq8AGVLURvP1cpFsSiAIDyXzUVIBsAuU6qmJ895ybHE0t27tC
         kXLVNAM5Q5GAwOiNULr/tz48vbJ5kyB99riVHkKxlwWhrXZRSaRa9oWZ5DZCyj51S1OE
         8yEWfSYfda2Y3hh33fpby3oU4QgzlTB7YEjccHsFA2jC/hvbbmXcN0md7rD2yn21gAQP
         R0aHLnOWpFRMTtLxA/vk/TFIxxS879H5Xp28zs50n+AzwP2BP/GRYLmW4SVXcWXUOa0C
         edoouReP+1OlHBMpAVSjxec0iZ5axXJKCq7gItACS03E9xGUsd7R3kYfpLyBB3x006a9
         VTnQ==
X-Forwarded-Encrypted: i=1; AL+hErHOleRynGRmVIduVX0XDajDUJo35kr05w/8AVh1ETWfT+1Iihl2h6jz4EUt3MVSvVM8SnCkrfeUjzq3kucY2QUo@vger.kernel.org
X-Gm-Message-State: AB4q+uFpJQef4zKk2RNf+nhB1qT2i2JUomOnUAssr8YOWgXkEOO9UCsK
	VbcWs0fXaOJc/Qi5jtHQBW4+ClZdFrUqtvcgdT8wo9ksXlQCM24dke54R+fSnAfEwQFtGGOn+zV
	TA+skCREfTvfqRPFWruwSni678/2WAphgy2rLNderFyp56BIzSC67MrUa9C3oger7juPFVh11
X-Gm-Gg: AZFdTZeEH+FO08Z8LpKDStYBRNUn1BFieev2t4gdxrHj3eJkD2Lb1dLoQJmJKbeosx1
	ImqkZSOIUmiulC0v6bKdht2A518AArfxXcyLQY8u24sZpTGTbZhRJrZ2xj+KkWqsdmlwWNEIucb
	ffHQ49g62w+8f2NIShB9VhIsNHWXfSpgQlcasmHE5xglz/GFmmXerOmnIivOcAWk2MXIQC4KsSy
	NUQNTfOXS6RkZP5gCSUGk8ZCYvqzQEr3F72K30nlkgK21AnVbO/tesSil8nQLTcxGk4gjGIi3BX
	Y/MYzNPNj/CJ6nbwaWWNWJ3fcuSmU9Qpvpw5+Mv7PEyXYqPLTnUwG5zK9v0r8Rc/vL7vXnHvH18
	XTM92C+5rk/iQZOaf8BqhimsqP0aZda7UIYIkK5DrtdH/DEGKxC3Eo/0etgJy9kwprZB698Hyt1
	Rm
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr3661230a91.12.1796844396359;
        Wed, 09 Dec 2026 11:26:36 -0800 (PST)
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr3661189a91.12.1796844395769;
        Wed, 09 Dec 2026 11:26:35 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:35 -0800 (PST)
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
Subject: [PATCH v4 9/9] firmware: qcom: pas: remove qcom_pas_auth_and_reset()
Date: Thu, 10 Dec 2026 00:54:51 +0530
Message-ID: <20261209192451.2978605-10-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+ZtOYh7y3Q/k
 BneL35PkNJKEobW6goTb6bt24Qy1yrpYanB/iE42pvXLidjnn893gnzfKp0RgMR+4x13vPRgvaE
 b/71YJzP1EXCs3NwrMw+vveXLMyXk9Y=
X-Proofpoint-ORIG-GUID: MjNNN4NguPjR_8qeS6t8-xEF-UAwsRCZ
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19ab6d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=sV0Ut8U-cAKt8JUqj3YA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: MjNNN4NguPjR_8qeS6t8-xEF-UAwsRCZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1HRTmKlgEp1/
 iORwuJ9heu/gVDy5VnW1Mditl1E804E0m1MdV2s07N/fhaSgxL1aPcARDuOAPgaIxfFMTGQerWk
 J2/dp/dsUTemGcof01YzSTxIQ4N+Qht/Kad67SCtabVjFm1xYV7B+FG2pd/PkQsgcAqDDA/M9dH
 UmXIgRYfTmyjpR4M5v7IiclBUaTWvPNuzQuwCMrAWQptJDZiZI/CzkmKmV4dfOjYKzBsV1yTW6L
 cdK4XBSEKR8tgDn8khqYJuy+ODDphpMDXttdFHWqUkqXUK4BLvE6Ok0pfyFgUnx6IKeB1R1xKxk
 MaJpddGMYM0eB/up4jkoyjJVXRd/p1eTUYp0h7vJd+M740QA7c/pPQAuWAcrVFMjwdDCe/3HMzp
 nEhlEtl54a1z/i4nMC5rgw5cUjDQFIKuFQPkV3wP+INqP1mQ2YjHvtEQhgRxkcF4iEby8JES47q
 RJIsw+Af1XJookuI8Rw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

All callers have been migrated to qcom_pas_prepare_and_auth_reset(),
which additionally sets up a shmbridge over firmware memory before
TrustZone authentication.  Remove the bare pas_id-only wrapper, its
EXPORT_SYMBOL_GPL, the header declaration, the auth_and_reset ops slot
from struct qcom_pas_ops and both backend implementations.

The internal helper functions (__qcom_scm_pas_auth_and_reset,
__qcom_pas_tee_auth_and_reset) remain as they are called directly by
their respective prepare_and_auth_reset implementations.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 16 ----------------
 drivers/firmware/qcom/qcom_pas.h       |  3 ---
 drivers/firmware/qcom/qcom_pas_tee.c   |  6 ------
 drivers/firmware/qcom/qcom_scm.c       |  7 +++----
 include/linux/firmware/qcom/qcom_pas.h |  1 -
 5 files changed, 3 insertions(+), 30 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 7fb3eae7cedd..689dc10250ca 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -184,22 +184,6 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 }
 EXPORT_SYMBOL_GPL(qcom_pas_get_rsc_table);
 
-/**
- * qcom_pas_auth_and_reset() - Authenticate the given peripheral firmware
- *			       and reset the remote processor
- * @pas_id:	peripheral authentication service id
- *
- * Return: 0 on success.
- */
-int qcom_pas_auth_and_reset(u32 pas_id)
-{
-	if (!ops_ptr)
-		return -ENODEV;
-
-	return ops_ptr->auth_and_reset(ops_ptr->dev, pas_id);
-}
-EXPORT_SYMBOL_GPL(qcom_pas_auth_and_reset);
-
 /**
  * qcom_pas_prepare_and_auth_reset() - Prepare, authenticate, and reset the
  *				       remote processor
diff --git a/drivers/firmware/qcom/qcom_pas.h b/drivers/firmware/qcom/qcom_pas.h
index 481343669e1d..52a101fbd34d 100644
--- a/drivers/firmware/qcom/qcom_pas.h
+++ b/drivers/firmware/qcom/qcom_pas.h
@@ -18,8 +18,6 @@ struct device;
  * @get_rsc_table:		Peripheral get resource table callback.
  * @prepare_and_auth_reset:	Peripheral prepare firmware authentication and
  *				reset callback.
- * @auth_and_reset:		Peripheral firmware authentication and reset
- *				callback.
  * @set_remote_state:		Peripheral set remote state callback.
  * @shutdown:			Peripheral shutdown callback.
  * @mem_protect_video_var:	Optional video secure memory protection callback.
@@ -39,7 +37,6 @@ struct qcom_pas_ops {
 			       size_t *output_rt_size);
 	int (*prepare_and_auth_reset)(struct device *dev,
 				      struct qcom_pas_context *ctx);
-	int (*auth_and_reset)(struct device *dev, u32 pas_id);
 	int (*set_remote_state)(struct device *dev, u32 state, u32 pas_id);
 	int (*shutdown)(struct device *dev, u32 pas_id);
 	int (*mem_protect_video_var)(struct device *dev, u32 cp_start,
diff --git a/drivers/firmware/qcom/qcom_pas_tee.c b/drivers/firmware/qcom/qcom_pas_tee.c
index 1fca2712d791..525b8a02ae82 100644
--- a/drivers/firmware/qcom/qcom_pas_tee.c
+++ b/drivers/firmware/qcom/qcom_pas_tee.c
@@ -331,11 +331,6 @@ static int __qcom_pas_tee_auth_and_reset(struct device *dev, u32 pas_id,
 	return ret;
 }
 
-static int qcom_pas_tee_auth_and_reset(struct device *dev, u32 pas_id)
-{
-	return __qcom_pas_tee_auth_and_reset(dev, pas_id, 0, 0);
-}
-
 static int qcom_pas_tee_prepare_and_auth_reset(struct device *dev,
 					       struct qcom_pas_context *ctx)
 {
@@ -412,7 +407,6 @@ static struct qcom_pas_ops qcom_pas_ops_tee = {
 	.init_image		= qcom_pas_tee_init_image,
 	.mem_setup		= qcom_pas_tee_mem_setup,
 	.get_rsc_table		= qcom_pas_tee_get_rsc_table,
-	.auth_and_reset		= qcom_pas_tee_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_pas_tee_prepare_and_auth_reset,
 	.set_remote_state	= qcom_pas_tee_set_remote_state,
 	.shutdown		= qcom_pas_tee_shutdown,
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index e246749363ba..35a87ad25829 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -868,7 +868,7 @@ static void *qcom_scm_pas_get_rsc_table(struct device *dev,
 	return tbl_ptr;
 }
 
-static int qcom_scm_pas_auth_and_reset(struct device *dev, u32 pas_id)
+static int __qcom_scm_pas_auth_and_reset(struct device *dev, u32 pas_id)
 {
 	int ret;
 	struct qcom_scm_desc desc = {
@@ -905,7 +905,7 @@ static int qcom_scm_pas_prepare_and_auth_reset(struct device *dev,
 	 * memory region and then invokes a call to TrustZone to authenticate.
 	 */
 	if (!ctx->use_tzmem)
-		return qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
+		return __qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
 
 	/*
 	 * When Linux runs @ EL2 Linux must create the shmbridge itself and then
@@ -915,7 +915,7 @@ static int qcom_scm_pas_prepare_and_auth_reset(struct device *dev,
 	if (ret)
 		return ret;
 
-	ret = qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
+	ret = __qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
 	qcom_tzmem_shm_bridge_delete(handle);
 
 	return ret;
@@ -1015,7 +1015,6 @@ static struct qcom_pas_ops qcom_pas_ops_scm = {
 	.init_image		= qcom_scm_pas_init_image,
 	.mem_setup		= qcom_scm_pas_mem_setup,
 	.get_rsc_table		= qcom_scm_pas_get_rsc_table,
-	.auth_and_reset		= qcom_scm_pas_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_scm_pas_prepare_and_auth_reset,
 	.set_remote_state	= qcom_scm_pas_set_remote_state,
 	.shutdown		= qcom_scm_pas_shutdown,
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index d80aa2b43def..417831df81d1 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -48,7 +48,6 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 					      void *input_rt, size_t input_rt_size,
 					      size_t *output_rt_size);
 int qcom_pas_mem_setup(u32 pas_id, phys_addr_t addr, phys_addr_t size);
-int qcom_pas_auth_and_reset(u32 pas_id);
 int qcom_pas_prepare_and_auth_reset(struct qcom_pas_context *ctx);
 int qcom_pas_set_remote_state(u32 state, u32 pas_id);
 int qcom_pas_shutdown(u32 pas_id);
-- 
2.56.1

