Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844331;
	b=z9z/7UQDSYTwBUoNpmTRFGXgkvSpDvy+pxjeIRTFghzFyiWPTfjtWWZACuuPSt0XbWue
	 KzXAhIxbPqLIkDnUry2F3KI1Dpoex2zypJ0DQfd7YNYfsyxFKavGzaCQp/ILx1nyJq++G
	 67VzbvwfsrfnfkXiKYMBaagS8JJLz8+8UNpSD8HDJwhsGyIvSJRPDr1pXlqv1hIZtm0dc
	 hNN010QctwBdFRcrnag9uR0lNUF/2r7DKsEPa6T3rVpQe3L6BkYWO/0ALZq6ntZWPcF2b
	 3FDVcbhVdd4wzXgZO/qPZkaFSgA9HkvMjtPDbfh6/K9+NV/Vj+eQPJpQcPzq7alh72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
	b=D6bLLSxGKv/qDLgbsGFhSAtLa5r0qbL8d60Twcic3OlT3vhfymQzTrmKWaSWaW/oIWwD
	 nnE7mGOq5ic/2diUVEYuUhSHK+ogElzZeqLKnW8o9T2DeiFJ5UXqYXRM5nnzK15LLMxxK
	 ctm/AgANOxT7e45FXIrPHkYeyHbKRsWvLN5vlrT4BaNR28xFkaJtN12GQL/UqpzutWKBV
	 2dFjBfCsg3SE2xz33DrLw0ehlY3uleq5iSt2rPo9EAKYrK/N2Mkg7IaoTWyNtuT/HDB1Q
	 3H76FRN81X9tajpFqjYDseQA2cqYxhzVB4Hxjklzx0Ds9/8vEDwiSrEVyzEFp4DDykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVQNlW8q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPBg1D1C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443D2606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVQNlW8q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPBg1D1C
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FYWQd1098625
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:25:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9J0xFFKYLz5
	2QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=; b=JVQNlW8qRJKZoVNGOgxl1K3zfOq
	OswQV0P4TTHH2pBU/579kxcSJepTNPqz2ipfmSWgg66jYWHS5LLE0ilNXeUtUTbq
	Y8MsbdphHg9ewKPnKgrW5Jt1uPXym9L+SDYj5xnCUA4aI7xQmSPmxIalPmDtTybM
	569btF7ll1EZlHljziKnJffvFCqhXSxxXpYMPHwsRN5zz8UeMFRv98XohB6h5wk3
	bYoOWsKLj8v6FZdWxsIVnC/e0t1mpWxCkOg5jukh8aBaGOMqoLaXKS6vB29x08xR
	3ONHxt5c9pF6X6mC6caaLqBTspnxCY1yolxX/H/PIFOmRVuvA4GHACUPhyQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr9e9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:25:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso581637a91.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844329; x=1797449129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
        b=RPBg1D1ClfU0qOQy23qfv/el2j8Iu/LLSm5i2thvlUErF8O44K4OC+OZBYGz7fbv9O
         j+yN2nJ+DjxRyJdC7spN8gwDbv/in4WwzD2SzWuIcMSBmUFYgCuyh0SRtNPDe+qWRjD4
         GoyCoRB4yJfmtYdQ47oq8oEAsY8L++LxPJRYe3dvbhZKHo1OOmCUpHMLXEjPJ1EQfDiS
         BxnIuA4jCxi7UnmbFn6/i+hpeVAF+thAsdYyr8qeQgZtJYzzA5PQ18PrFtirq3p/Ud82
         zuJdYNp+1fTNeSjQKJW1bEPKXzXUbEmmMoD6ttcWKOJLhOEH+n+rCNXxQSdrrqW1NIVa
         d8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844329; x=1797449129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
        b=zaAUqtUAN63pH8Zx7cNUY9hp32rbqFCib3t76RWvvpsKbD57yi6BijUDtFwYgL64lb
         4IuE8vhVT1bmJ8RxkOuTYN+oqlSKvg9jiS4JhS/V/Eb2n1sih0E2+urmD5W0ywX0BjBB
         ZKM31HiU5uceZIdnr646KIVBBsxA8xCqBNC8sPqi3G22YmeF/HTmghuuFTdqtD7PIJB8
         UE2jtT7qxsZbbcjjuhKe5cLFbDz3GZdlvtFiwD8RJhlgpxKsvTncW2NqywOjN4aZfbKf
         4TGm2+Fl/lK6+wb6OztejrcMXeSx+sm+3IBLV/VBrHvqOwoaYV1En+/l3yCPHxpfQGM5
         ybew==
X-Forwarded-Encrypted: i=1; AL+hErE28CZepXDi7DMdLEYNKdm8x3LCM2tYHeClzMBmjdcr63RnhhQ8StRSqeja7cX5jlR1OTyHISFs4wzipE6dV3F0@vger.kernel.org
X-Gm-Message-State: AB4q+uEVvi02r6HSshz2dTBO67GdFbZmg5p1n6ehQZ2eqZrUPHX/gfkG
	JO4gwUioFFzLRAsEeGK0bV/f9VwVo/9HygQl6zNONgncEQoynNmPcLpCUAo8EjmzJ+mHgOqnAe7
	lpOJ1XzQPxBr4ZWGBBGfy+r1S+ign3B1BTNtRlbj09A3UH3Vw+U/KMc26Lm/XHNruyUSJzmg+
X-Gm-Gg: AZFdTZeXqOg0HusOgugRZePgo/oXSqCH9QlHj5+rGmkoJj9s3rUlVnFv8LTFI4PUNKm
	17ND95TK6n1ti5ysVhqu+jp37V69/O17d6M4DrkP0CRf769hj4bCpxjyNA6K+daySXwQo6Gwktm
	2ZmJ/09qr39mxrQ5gyhXyqqW/5eqYvFgXzBegoKyuth/Ea+NybgRJU3Y/DgSLNm/Nu1rqD7c3B0
	G/u4tM5iu02i102FRIVXiC7UyPX50IrEd8h/w+fQh0DHpcTeNOjaaoGxZV+KdJdHQXCzMBhOfRp
	Ly4YArzTVwhbY2SKHp7wY9jbNpT743g19D/CmJlCSq3RKCVewZFY9yyrK/OBJHa3CsPsMYtUQOQ
	AcClylufoj3y1e3BknbZA+q1W7qXDGx2EXUWMYiCqidPSmyoq5sqgIksMCxhbxzQkUz7Za2wzXR
	rp
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b86f4f9603mr4499555a91.53.1796844328809;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b86f4f9603mr4499524a91.53.1796844328368;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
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
Subject: [PATCH v4 2/9] remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:44 +0530
Message-ID: <20261209192451.2978605-3-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: KclE5Jr2BnXLiNcV70nNGGK737E5ZwZZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX10hLx8XKrSdV
 mJ5+NgJKf7wAaDIKF8pyj4n4shU/h+T8JDWBkPd74YZJVgnpISTrEZR+AX0poGOSWCG1te9U5eA
 USIjpSrb/QImt6SBDNb4Inumx5vV4nY=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19ab29 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=BENypEIf3hN4rM3MEzYA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: KclE5Jr2BnXLiNcV70nNGGK737E5ZwZZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXxDdKp9b5JjVu
 vHC+wp2ria2lfgOeSfEFlu+b46NYi+HUDksuELjpFa73DFptkLkB5XjjONzZNDbri8B9XoJXI1+
 0mjsajAtrwuiOw6nFoJeU7isru0WDnig5mgZljhi4jQW/z98Q6rEYfNQC/Aidr+bouyuFapwvEN
 HWxyRRx7vchD3h1Gjp0bx5PCFaEhnP76HSKOf8VCV9Q7B+jJaVKGWTIEKkMJVQBCowcwb9bveL9
 8QioqsE0sCKNWCF0Wilyz75MGzYIMciFib6sVoeUHlZtXYymb0g42f0beIzwZAQlnZUFbU2GVKo
 e3SP+q5Ux7O0jn9jkaVZcQz19sn9bIDDo4UOvXx83Q/sKDj5Roxhp+K+m5hzxWFyIUZ/UDMbqKk
 b+nSL928unWlZ++bCh0L3IDNba7YikpBqfFVo/LbstVcUHdmktmDdu1qvyCnvLHGmm5FKNk1Spk
 FWsiPK1B6KfhoeQb97w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

wcnss_load() calls qcom_mdt_load(), which bundles metadata init,
memory setup, and segment loading into a single API that does not
expose a PAS context, and wcnss_start() calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is
the intended behaviour. However, a new qcom_mdt_pas_load() has
recently been introduced that works with a PAS context and can
handle everything qcom_mdt_load() provides, along with additional
functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to
run while Linux runs at EL2.

Allocate a qcom_pas_context in wcnss_probe() via
devm_qcom_pas_context_alloc() and store it in struct qcom_wcnss.
Replace qcom_mdt_load() with qcom_mdt_pas_load() in wcnss_load()
and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset() in wcnss_start(). The existing
devm_ioremap_wc() mapping is retained for wcnss_da_to_va()
address translation.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_wcnss.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..840fa67a6928 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -96,6 +96,7 @@ struct qcom_wcnss {
 	phys_addr_t mem_reloc;
 	void __iomem *mem_region;
 	size_t mem_size;
+	struct qcom_pas_context *pas_ctx;
 
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_sysmon *sysmon;
@@ -157,9 +158,7 @@ static int wcnss_load(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_wcnss *wcnss = rproc->priv;
 	int ret;
 
-	ret = qcom_mdt_load(wcnss->dev, fw, rproc->firmware, WCNSS_PAS_ID,
-			    (__force void *)wcnss->mem_region, wcnss->mem_phys,
-			    wcnss->mem_size, &wcnss->mem_reloc);
+	ret = qcom_mdt_pas_load(wcnss->pas_ctx, fw, rproc->firmware, &wcnss->mem_reloc);
 	if (ret)
 		return ret;
 
@@ -257,7 +256,7 @@ static int wcnss_start(struct rproc *rproc)
 	wcnss_indicate_nv_download(wcnss);
 	wcnss_configure_iris(wcnss);
 
-	ret = qcom_pas_auth_and_reset(WCNSS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(wcnss->pas_ctx);
 	if (ret) {
 		dev_err(wcnss->dev,
 			"failed to authenticate image and release reset\n");
@@ -599,6 +598,11 @@ static int wcnss_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	wcnss->pas_ctx = devm_qcom_pas_context_alloc(wcnss->dev, WCNSS_PAS_ID,
+						     wcnss->mem_phys, wcnss->mem_size);
+	if (IS_ERR(wcnss->pas_ctx))
+		return PTR_ERR(wcnss->pas_ctx);
+
 	wcnss->pmu_cfg = mmio + data->pmu_offset;
 	wcnss->spare_out = mmio + data->spare_offset;
 
-- 
2.56.1

