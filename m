Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536747;
	b=Uxq5x3K9P2c7ViKBNLAokM2xyPQCTnrBDNBYoyGLvUkLvVNzaPnILIEQKKxsWXeLM1PE
	 wTHCvXg+c7xJhmsdz+X1xHS/l4Ufn9DDnM7nTFBqV+ty0rk8/yBsL8cXuVeQbm0u7tOL8
	 I8XDnsehuAJxcDzBy6Lfqu15+0Egg8iK0VnfftcOwiYmLYXHCtE7eowB+Y/P+qnQFjkm5
	 J0qP0B7m3HYks/axmL18r+z+sU1z2E9oK5UEzqViYw/UGHjvOqXzbgfwmEC8CRnrvyTK8
	 GFrJleEU314vW8PI7n5jdLlxl9i1r1rsVR+qOm9X1PB8CKP+r4FpLsTsvLLijjKxC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
	b=WhSKr2dk3ZS6eM1i8n2M7t4DE9++Sk1IZBQbsyvCc3jDa4ZXtFhJLqZlQjLqgjnnAVIc
	 kTZeQmMQ6TMBNhYhZocQTAjbGYLjgYAJh8QrvcH0a76tm5gYqhOOEqqY9uC+P9H2uDBgP
	 xidPQLyo41v3t6fTYDOmEhkE95xAxjtl7lneAISFp5ZlGaG0rJvS1gIyrvVdHcgWLqJsX
	 SHlDzVZody47rkxM30+Ev0Q63MwHbmMqw7l1QCClNuACALmPw3LR+co0dwyFTc1cU5jX0
	 ViqDUIP53mPpS11eRtWWBsBUgnITO9fbcN6NkL+TgVj50YsNNI1JjYvtWlVd9xgtMgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ETr/nSOD";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4B4606A323
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4B4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETr/nSOD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaZdJ224334
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=; b=D+9Y3bsFAG3EPyrh
	T7K49tkGUAc7Ik4fwXPDbHtkmd0dyfPZmrLvqbC3FV0p8XpcFpBtxwoEQdELJBRi
	pmjtIaEa7Cdru/wTHSyc62xCeDqxlV+Zflj5znoTq8CZlzE8CWi+9oaBe7fYYLpd
	w/USPOgDrvxr5ldVlFNniZWXx9pV9+suzsQNZ0cGZ3lWPNsvYEjVTQXaNFtF0N3P
	nCcMiyV/GunxOeR1IJov8GDbChCpd+xDUySuDKI6xsbZypM6fL/lTF02z0Ymto0W
	DeWX1IqtXHEn+AesCqxqF6oSzpk/TfEdef0MBbrzpE/9Mcf5WPNnqxOFg/o6xHIw
	ceG7Dw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639f5so198093185a.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536745; x=1798141545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=ETr/nSODZpOOMbxSbXFKdqIg7GpOv+dv4g3liTgJhcx6hGqLYLMsRKIYmgQfVmqs4T
         3EbpwrryZ1xoWS5IwzaVAcKacN9In85CYzfyyLwLYO/NLj5WPJLAEu7UiB2Tebvy6zZn
         bCyI2uDG8j0nGUxe+fKOjIB9A/Bbs5aoM7vHfT4bxpHNrweE1tUnlIX0/cUym5Op3Ept
         MQ22HsqUo6tZ61U4p3qM2WU8frjyIl+QaLFnFR6YAszsUp6Notib+jIW0iZo9zQOVyDL
         lphKcxyBlxgB4OhWr9y95zbhZhZ/yAlNjRg7Tdl06pd6KhL3X8sJb6WcP+TTlh8Rordt
         FnSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536745; x=1798141545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=iLB397ZrnGqjMrkXyAJVw7y+oXIG95jtZzF/zqY7nTOFmM+6XD1X7F9wOFWMK6sBrq
         yIRMGoxDuIwWKqbep71pLEUfvnP70im7avLWz69S8OVIruf6xbZ6dI2t0pFGCKdfJ8NZ
         5Ifw5OMtEQqGLQdNNVypzx5CtB+Cv8fZ31l1+M3YwLug9DJFzXTFNcEMjB+Cx2rd1Aqm
         h+YCIyQLv5J5SjrAAUgY4/jVEzUrnRvi65saIX6fq6FYKyswkovqqUmOuuxcbH7sDlzT
         tO8o0HYblgC4Q7nDQMs+Wb/UlUs4a15AkU4f1cZs1g2kE0LzYgf/xSIWAoRnCdoTFDOY
         lAlA==
X-Forwarded-Encrypted: i=1; AL+hErHBnxm9bGnVAF0lO/+fXkop8BY7kinMxc/F1d7TYcVv1mSVz9rVipkNqM4gK3SW5Jcyil9TqlbRKCuPalB7z0aE@vger.kernel.org
X-Gm-Message-State: AB4q+uGQy/IJDZeWjqCQTefnxeGazQ3qh4dU/h+qMj6Nke4eJHuUAdv8
	483El/xYzTNJLggDEI45MkA9flu+2n3g8GlH1aJHUKf219Fzo2uO/4sGMc8za6hHXKaOLsMc2lq
	obEEhEjofIQNzjwgDGYoQ68e1sK2ocqWhsqsQPBh2DudZxGVA5RufwFRXAARnvXhdoypvkUxu
X-Gm-Gg: AZFdTZf89GEatpQXj2jfNk7j4J7XGYb5loTXgUTchZlA3CCvkXxBp0rwqdR7iFX5a76
	QoQRF38y107PihVbqoFwfVUSpb6LLYkipluyCp2H6/ihdx5KH99L62ibaFY9gA3TjI/DQDmbv+f
	/LGdr9hTWAS0YRsM7x36w00aIUDI7JiAHjAwoaxUHqUX3Cuza1xcIRjunZCLTWbkfSVcoX01gM+
	J7cvWMx5bT9ZaMa4Br6QSvyzc2Kz5IzH05Nu8ffHuHNPw8uu6rFkwI3e1/WiGA5DJa1p4zeoVHx
	nc3ShC9jzxWscNyzmNkAktoJRulovmBHC/e1WyjTIGUDBEksM3UTKG13s69VqKBnipcfrAB4+vI
	tnWSWFQYZgvx4SOflhy5zuOCuazuYPSn8P7RmmUODDgJZ5G4NHWHnYKUCrpbo9eTVmc7z0ODj73
	Ck1Oe+zDExCYdEGOig3YAfYXDDylwV0UqInnk2JXNJ2O8rxvXTWZwOQ+aXJMB5UXib9uT+xiYY
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540615985a.7.1797536745431;
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540608785a.7.1797536744837;
        Thu, 17 Dec 2026 11:45:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:31 +0200
Subject: [PATCH v2 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nuOxymRWzGBYWZN3eBrKVV3b7zBmPpu/4iwqWOiE03c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDve4pcB5n7hTD0hvfMdevcf3UxQZAqVX3/Ko
 3JdOui3FJWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1QfAB/4/bYmYYCFQQ6PhL+V1kHseuJeOqvB6R2xJz1j+skFC0/lG1XrdgO3l/z8pdCi5p8A/P6t
 oYNihViq5ur57gU2FEfctbgW3DQV+GP177SeE6N9TiR//CQW7c3veO3u1dAmfTF4TIIIZhclD8Q
 q0/6kdiNBd0XueOZQnkdyJH8cJbr/1UhhKTUpokfvZcyg8xSvdFN3LB+Ijw0T6MEdq6Fty4Hov2
 LzXFTtFqT8qxTP68P2H5XEKSErxGSNt7QXDZX3on8rdG2+gp4Fmry773igRLjcGWXk+oMX4q6Ix
 y83Y/nFzWWld1xgsFP8PDJiHc3U5+pB+j/CQs2KUGQ5V0JCu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXxIT+hDTpoHta
 65tp+5ByLXLidHo3OsTaOT6ki9ZTyRjXoD/ZHmk+xqtKbdVxb1F7iLUDaURPftHy0cqH9JwtFGH
 KS+MrgkO54D1xgpp+SaNSr1gf47J87Z+hmDT0mJpDo/W6QrJTm4K/C1Bt2lpop6YFkaTXovZ9Du
 vwndD3w7wOD6CDD+Trk1fA37SY0rfG3OIlNEshFJw47hEMd1LGYe4s37rzUmldsLLnZd3vYcw8F
 ClM/ZWlw7BtpcOSD0hFK+UgporYN6lA6gYaOUn+N5sk+i9xXtwNM/TwwoI+m65Hjn6kPwswismb
 0e8+HIhtM2AmBXC1s8wWl5ouU7pPtaPnMx6fUG+KHj+v0aUQObrMDAb2flwNbOljQGE2QIADDQR
 AB+tw9s2mA6PCXv07AtMwCwQ84ABS5B8wdLVpMTfYNMVVKfXjSEvm7T20h/79zW4k6dURyViXEe
 g89hd9D/YNjHRuzTbbA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243bea cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=9dXi-s5FyU_AJc8qIs8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXwPE5+AP+N27o
 Q6E663mey2imUAeeSAIOOKhQC5A2cek7A7a5Ax8id5nLbfD12B5v92vFN8O3DrirffmXOqLKo4x
 5KQHa8Pb2L69Deri3tCe3VRAcHiAN+w=
X-Proofpoint-ORIG-GUID: QmE62qfgsWUJmv9YenuqPQXDQkP9PBis
X-Proofpoint-GUID: QmE62qfgsWUJmv9YenuqPQXDQkP9PBis
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..e97059f52585 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas

-- 
2.47.3

