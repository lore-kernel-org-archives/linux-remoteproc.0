Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246226;
	b=PG6bozRm1CLKxUgtAKI1OWwJSR6YMhouY0+0bIRJEJAPlkZDQAtp7JHJHiJwwqU1717X
	 fHKAuuYOi9QSTVK211+gsxrU1fvKqTdH3jgu46DIBbsj3R9VLLOrqHb/lSwgy42NfLXzz
	 XRSyIwpXHmNMO0eFwZU9jsEnrZ2+XXcRCJ7dyBpHQd684iTH0194357erSOGc7DYBukm6
	 miXkExCvz6aNEreOVKdblOd/WiBJmxFeB4B1cqeLDQSO0AQasql/ghkbxdhm3t8DlK2RV
	 vx8YmgrPDRBnnHbmdR0jOBc1QIphFtt3wIZnf2OSfiY3/re+UQYoHzrVSDwPab4OFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
	b=FgJ1tf2KBumlGDvhghpQ7yJ6gxYn1Hb9QJd9Mg+uhuDZrrK+Km0ppZxziDlgfyM8QmQP
	 Y8DpeeytwiLt+yCPS8NHvdIX4EfpHyxzdF73qKquUqVvWIPAZHRrNefMonGnk1rfppAVv
	 jZFV1mKbDZk/Gt5H5buVqOgNQBRFgXlPiCuFH0hb3JaQBTFdkQPDE0zHdxSfMIZokgvwW
	 BAprzK9WMsMBsYob+rLu+dwQilNbQKcmuZWx+5p4kgn5zNqssjppAlXpfUPWfqWiTWgnu
	 w+/jUwa+RWqRPx1tSEXPx+M0ZXtBsLu9/ZsIgZrpWEz2uuJyeJKbFBLIiinFRcjlKcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cB/s3aZ6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9697606A33A
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9697606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cB/s3aZ6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEB3jeV1047422
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=; b=N9kc2Dd3KLeVwgdy
	MQs5m6oNY2Le9Xz83v6sV3x7Lp7c0kV3UW0uLpdUc3dKjIXdHTLARd9nT0xe+VDC
	LrFlwnZIItqFv1kO5qj7p6CmHQJRfbo5c3Wl1c2cCA92oC/b/rCT2gishWTv0ODg
	zIgmEejMfv4WEATF1wZQ43uxDR8rLtY6Lcx8MePBm8CnLlUWpJYYUc9IPMa1dcY0
	dKn9MizTUdv9CpETTMAmA0JwvG+exKxyCWA+pWaw9LJTtM6BQ5LT0cUV/TS/Dj4L
	7fX51NPH0TbcMcmRDdw/GaYKcABzByofH1n1PupQFWZrjvDKvpqfitxHS6aOZ/33
	AxlSrg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr00r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so107734137.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 03:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246224; x=1797851024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=cB/s3aZ6hd1WOKrxm4/0m0tPRBNrygHcNLPD5not82ZKDmaocYlK98pDXWVuU6OC8x
         sQJcOfkKynGCIwky+o00UgCJc2pIxrlTxnYDS8cc/j8HJOADrWMCUlS6q06TPGZ8pW7P
         1aoE1t5WDxMuO2SI3uxEWEOGSfEvyOq/lMlhT6fbwdhzNGuQYpeHFajtMTS80BSjCtJa
         3Nxic8qD4V6Y5mwlQzfvFpxsmII/E5m0A6zVWQm4MP2QMEqTtVNM9l/T4mzSiNuXJnAI
         7COvyv528nwSnL8wKMq0sX6h4QjF+aiAHWUVS8u1QB+buOX6bFfJti/xDJK1Cd5ygCP0
         aJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246224; x=1797851024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=f6Go+EVWIPPf1VUtzUhBjHsXTwQSwuB/Axno2opvY0l05v1Al89hhiABb731uoj1L1
         Sh1rIVH0+oMOFGouhFLlUZpFO2FBM9y6uG9C4MBJFMs+GXhcU/sWLjSmVXXnPDi1La09
         mJ+GHzctdR5NQehdBmK8Pw9voLpH3ouQWdkKwmpMIL8I8p7lhZDycJ6t9guYNM/QDDYo
         bFPh7EmeoI2ty+s5pxm2tMfIg03Uv6TdxEU1y3ktF+JN2nHMWvW6gresIhzSRNoHOy9K
         mFFgTbPQLtvG416AfFV5NptY/DwhVFDXSk77tDr7zyd48xzzFyUa3MrMl+F1c3En3NmU
         s8yA==
X-Forwarded-Encrypted: i=1; AL+hErE+eGBeR2MTSF0Nd9ntZMgG3YiGGxAeu0y8yEiErKUUIyTjI3REaIfJfihoqGgKgN21XW3sZkty/I8HKK2xyJvj@vger.kernel.org
X-Gm-Message-State: AB4q+uEWaLZp+uCqV3t3njCHc8fprVdaLhg4FynQ2zNdlVJ4qSgpXRRO
	mpQQpC9VkLts2EgIhSqwBFQecNBVdqQWn4FRi65IW1LHhAzabNAGqaBRgMPvvML/ddCDkKKCfLu
	ujHHOV7FDTzNljfmKNf8+ubyt49QZhQOZQtUwdLoWaBTMOxCmmdq8ZY2MtQ7aAIqCTM3lTsBG
X-Gm-Gg: AZFdTZdqyGtdYJ5zSiwX0ELyf9bLnYWrhIx+i6aASak6IldrRFPwNXUjXQo0HB775OQ
	j4H6bM+TPkMWW7y21g6W4QLxgzfPSHrReKEF7x/y9g9Xfu6HbA9kfFOpp3LGrOWDXrncdaxxvst
	f5YKdPRIs8JgP8qNhjWPlY9s7CBQy1IsWpkV6RQ85eWysvNVdKMZUFXBCrjsp6ceuMiAM9su91v
	drdnAu3P72X3ai2567KF853CHcB3UQWdj9uaa5p6CtxVt8vq8JvPOxWk15BTwEK3PO7J+bxwtpX
	v/TlB7bOf4pS61TMoIQEvC/+syh/C4N02s2okkXFvamlwoIIDbNULhLR3gdljX/WK7e0qx7MU6O
	czcp9Bqor3/IVQr3QhoL1ceE1ceapMefBhCXYoizOn72rxHgk1UT8uVF15fMrHO1ggIQ+Th0=
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662386e0c.4.1797246224062;
        Mon, 14 Dec 2026 03:03:44 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662359e0c.4.1797246223606;
        Mon, 14 Dec 2026 03:03:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm162936566b.12.2026.12.14.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:03:42 -0800 (PST)
Message-ID: <fa4ee6b0-8da6-4b24-80b4-a0185fe1291d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:03:39 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXx67k5nQo8epS
 Li5f6QPopjZGNxF9rmYp69q/PKkxXOf8R/D9tgUfOQvXorcYy7QPglszs+1TyD8PUqbSAdf1kci
 belFm6cunAS4ds4KJvQ3e1tJ7yO5zXFJV4K0wqFnITwwhXFLkt8ubgAa4mcvPSMZHyJbl4/D+rL
 VLVwrsjPPdFXf3N/OQ9oTRkJGW9QEfcfNPs5eKye3XtAFs1YLhfuglKITVuENmqEoMAWNUjX3p3
 MJBuTDQT4e557wnAA6fj92FKY8htOGIPEF82Hxt2fk2Q2Mu9TskUkE6JN5KFov4mY5/iV135PRi
 FGEjhtMFY0VTrPUxhw5fJBjy8/otLUAyiu/Tt+8cZP6DxLcVocPmTZIXYqYyIJDqhmh6E7AMOoT
 nxZkd4Bvc9vMdExfTNr0IBVswwUa9rymzWGPfkZHgJx4rRAHHbsFK7ZXn1vUUA4ELjcvm31A5ZW
 23AVi4K+rbIX5IZgf4w==
X-Proofpoint-GUID: LTblONNL8f2x49oef575s1LMdCGqWNB_
X-Proofpoint-ORIG-GUID: LTblONNL8f2x49oef575s1LMdCGqWNB_
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcd11 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Uc7zbK68glLzCzRwQ7AA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX9qF2e1/tYEXm
 ga+ITkwe6N8vce3HBKOEtNfRTLxKwClfxsXIPcOcUbvdNXmWUFBWZlsbroNof3jmJTMYFeOrQkq
 OdZFtakwz7DwoFEyJLWdSlFrbPOazGA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
