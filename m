Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018618;
	b=G1hh7rZK1G7HdKRMOZXdVXcksIRJTU07D2Q88IjNDnavvEqpc+BwSUPaXegIGuumhWmQ
	 UOrvDePttJPrnnNpC2bcsnIpCS+K4fFfzUO6ApxGeogiecceDHIr1EJZIatn/39SvAW2y
	 Q0M9kzgNg12VAoRjxXGaBNYlPVy6IDQRKQomDBAyYYYoRRTaYQZoy0nDa1gUI1QXF1s4D
	 O59yIp1b/IdWhVzpOqbz3ycWQsGDlvgdBdmj/Gs/ST4LUy+T/FBttJdA974PkAVIJ6J4U
	 cf/YMkSrllZm7wMo6Cl7NfPJHbDariXL7t+DBedC24J9umIbJ/c9QrnYjhHpY9txzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8mlhMoKEqyU=;
	b=wlEGba4Knuy4keU7begljAhHBgfNCfH5B/4qPsQhquyMtgRojwXGsQ7SbnZEM3+ryYPP
	 50I44kiFcbniLPC5rzM7TJMG5fCATaH7BaXTyh8f6izIR9GwpzuBzy3DmZMniM5q/FzTm
	 H8htQhVHJWiKwypvG74JACgHgU9xXn4ReyWwDauUtIRpqWK4QH0gUqt2teOt1FaH6tVIR
	 ik+F1/+6QiG7jm+QASy2WBxhIn7JebypJAMbcgbiJPosyCMeEJirWFWLwc9BgUcXZhCPU
	 ec1SpsCF363tjfS+eZQuGc1+k7ZX44Su5G4qRcwhHo5OiSvKYBNUAXSRqDKOzpFz2mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGcorpbJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQ6lkb06;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C9D606A320
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 06:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C9D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGcorpbJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQ6lkb06
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLbo1808460
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 06:03:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8ml
	hMoKEqyU=; b=jGcorpbJjfrVKsUrr32wXOIh+3mB4/8bvI5wXW5Ayudqg2CYA/S
	PV0zMpdDMuiRvsBAFQn3le7I56k7Meaj/Tr+2TnbYH1dQWzQQmQKCX2nagHwtoGk
	HEYb0OVo0Z9jI6tJwouGigyACMwO8A3UH11j9yYTzoYgJAjBI1QvcQbIw6ekgqt3
	jhb4iLgmilQb6sPdH0uMshZXoLXkoQqYPSuqt1Oki0NEU0HeYhVcNkQhoymmo3eC
	3ZVaHe5sdtv9L+EaNJ9OYnRk7XOo+XqoO3iEHwsGO8nsC6qTuKu4QjeokkP6pteP
	npjiEeyF6h+ycLLpOJ3BbP9r6m7JMeIIyEg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u4vn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 06:03:36 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45ecb9dd589so5292460fac.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 22:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796018616; x=1796623416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8mlhMoKEqyU=;
        b=bQ6lkb06ggEWTmcM0odJKauPgstaU4M4Ghb5A3s8gDkI0CBqo2XR1R9rcibx+Vg7st
         fGMqBuelLEsRu89e9KWpnDI+0fU9RJf6KTBxKFEY2WNSLOhtvy17CKNb8r/jGYS+pSPZ
         1u/edVptpnqT6eFH/KKnpjuoR6YBhKvJiDfAfTciNUno1TsB/meTkH5De3kTq7JCOD72
         lCJLWq0D9S8QoDh+DSJOXeFQc/RzvAmCRozLsoN0NlM7OXR9rQg7/ci+TCWALGzwbe5J
         Ubua5CO+YwED/kkySQIolnE5d24rKr45anl1PN6dMmFqrLvC2Rme5sEHrVdy/Fw6FASO
         cGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018616; x=1796623416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ao2OlXsfdheUmYh/MyKdCv+v8Cnd3uwv8mlhMoKEqyU=;
        b=trrBl8mBo+KonXWtgUeJzJsjRRC4Nvn+4hFFGhYMFQmLhxq+vQoibOF7b7eIZGyont
         5zjRGZpSpvpIKfajokXFSfMLa8WN6Wf5KCGeK9ZhDKa9jxO8zjfc7/UIroRJxSHZo8cx
         jxg4Pct2eMkd1+nGbVbWe+IK6HBn4E8jReG54uks8pmjQlYfJBUHQxSd+GMCw7WS7cWB
         oHMC3yABspvgJGYv6OBamBYwgHUlcAwiqwR2WMF3vUc9Co7+p+JPKS50WL99RRDV4N44
         Kgz26bwQ8+euC2GwuBIgC5h9JcqNSIF5Et0oH24ASA0fdAuirFwW3ZzHBLmvZbVVv9px
         SXqw==
X-Forwarded-Encrypted: i=1; AL+hErH0Q7cuf4zWyMfEp4BolTGfJ5o6Vsl6UMj8Q6Bf35fEug9A/uRcAMxhT+gZj3cl9SGZ+KNr36aMLB4xiIPUOzWr@vger.kernel.org
X-Gm-Message-State: APuU4Z/aUbpAmyAZjkwK4MQbO69pBW05zq3/osWrTFmlvGxbzEitvd7A
	5ArJIkUcgS2Eop9snNHGGSfXSu7eKmcQBi1SxFXLhfW81QhIUjIMKbLyRWiefINZkaBgpA8la2D
	1pQQEbpU6u02cGostW1yPI3ZHTKGCNAjE5O0tLN3O57kq/GTujX4g/N7uet7yq7E5hNTJAOI4
X-Gm-Gg: AZFdTZc3T/biqZHGxloAdOiuzMErAITYT99GGNJo1FA5OiysYV2BdTdbGttAQF6jNTh
	oMXMVoJlLhisYekj0Ifp+L4XBA6NvelNSJ9h7VmsvTlckNT1SaM73b0TtRDygQJjOBkzD4C99Gp
	UY10eqznp4rIPxcUHRDj1AE+h6k1t/bBQfRV4ySNQj+HqWaUtEAJlpQmU20xQUJs4dDfmmJiR7J
	tuVXKEU2O8v/710SarMPjKNrZMLeDSHz4K2R0abqzegd4nUdiYFRwuFs4DjMjQAg1Lbrr1rPka9
	VT4/jwtfH3CNMNG1L105vl5qdU5fhO2NZgNBsRMKqf5a/kaEKs7SfJSBUBk2+3/arOhZP1MEsa9
	tSiGzhdysIB1s+0Yiwwal9Gu6Y/w6TTk4nl3ssxKxTtaB2RDovmzGPCDMmLRCV0RUaGYYQHlQ3w
	xGVezsRIRC0ZpeaK7I6NBTaLB5bsSOi6qDF2v+
X-Received: by 2002:a05:6871:5226:b0:48f:e0f6:c46a with SMTP id 586e51a60fabf-4bc85403decmr31153530fac.56.1796018615634;
        Sun, 29 Nov 2026 22:03:35 -0800 (PST)
X-Received: by 2002:a05:6871:5226:b0:48f:e0f6:c46a with SMTP id 586e51a60fabf-4bc85403decmr31153513fac.56.1796018615146;
        Sun, 29 Nov 2026 22:03:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm29489986fac.11.2026.11.29.22.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:03:34 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, abelvesa@kernel.org
Cc: quic_clew@quicinc.com, quic_rmaina@quicinc.com, konradybcio@kernel.org,
        rajendra.nayak@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] remoteproc: qcom_q6v5_pas: Don't mask shutdown error with SMEM lock bust
Date: Sun, 29 Nov 2026 22:03:31 -0800
Message-Id: <20261130060331.534850-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfX8EmvxlGKL75I
 G8Yhn6zW4MUU3r56p7pZJcOlOlSrtpsQ80Sq7L0d8Tttvblu1Fo+B7FnBQfpCgcgJnvBUVROTli
 CF1baLpRNH8GkmFGfm8TqUT5coFt0CNTQh0HRa+HjBjQHmcCTs1+6SWdFxRgHTQJ3kremQ/PTCx
 6iBVKFCMXD3FHrSWEUB+ATDpv68ooguF9sy7G+THjLsFhuE95g5PbDxgBDGNxaoQVbot44Dp1w8
 NKS8madKOXSEio2r/36eXnHcSgJxLXaVgXy+c5Vi4Hnf5bzuv20JsUJXG9LsoGcxJjreinwARN/
 g9TITW9jRtDiGTYgdtExDSAzj4yWyzDkwe6JaIk+DyOsEtSVj6BKUXYkwziEnvsz/AjUTJ7jEAE
 4/FmuUV9FXZuQCHs3fZ/Sq8q3L3wkASD9zUiQUIA3ic4GjePRnJVUcDkTj9sJ0Kweb+mSvroro6
 KoZlCS/apmUsN4ezRGQ==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d11b8 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6raA3mogJySG5YeH4kkA:9 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfX55HYJ50OD62r
 TFNOcPQnt2uaRyBr+JLD7EtkvH7vuFRlPfxTWxIF614F7ZL3+4J+ekV1kNyzE9tC7XlzyGVp5TU
 Ei6YvEox515KOZk34DJ50F25Y0vI6Ps=
X-Proofpoint-GUID: _T-4putDfZq1xtAVs0fKjqs3hBQT-6kq
X-Proofpoint-ORIG-GUID: _T-4putDfZq1xtAVs0fKjqs3hBQT-6kq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300023

In qcom_pas_stop(), the return value of
qcom_smem_bust_hwspin_lock_by_host() is assigned to ret, which discards
the result of qcom_pas_shutdown() (and of the DTB shutdown) collected
above. A failed shutdown is then reported as success whenever the lock
bust works, and the caller carries on as if the remote processor were
safely stopped.

Commit 9db31edf92dd ("remoteproc: qcom_q6v5_pas: Fix error masking in
qcom_pas_stop()") fixed the same problem for the DTB shutdown but missed
this one. Keep the first error and only report the lock bust result if
nothing failed before it.

Fixes: 568b13b65078 ("remoteproc: qcom_q6v5_pas: Add hwspinlock bust on stop")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Changes in v2:
- Drop the Assisted-by tag, it was removed from the documentation (Konrad)
- Link to v1: https://lore.kernel.org/all/20261127092656.2064915-1-gopikrishna.garmidi@oss.qualcomm.com/

 drivers/remoteproc/qcom_q6v5_pas.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 232bf9b349cf..80740c1bdb1e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -464,8 +464,13 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (handover)
 		qcom_pas_handover(&pas->q6v5);
 
-	if (pas->smem_host_id)
-		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
+	if (pas->smem_host_id) {
+		int bust_ret;
+
+		bust_ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
+		if (!ret)
+			ret = bust_ret;
+	}
 
 	return ret;
 }
-- 
2.34.1

