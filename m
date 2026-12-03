Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309628;
	b=oCwVqABEdPxvHRfhMltug2mPpwR3MAFJE+b+f+DqR1hW9Fr0FlkpTGGt/YE4cpbffKP2
	 IeiKc++APZiwdySjxIemVhypE1ZA4dAA4mF8aPFzt1afVvxtD9CAOaGJ3xnEdTj7SbVh5
	 2/pQtlVm4/hGcZy4MgZH6Oqiz8j/5ZeVRdmB/UiTRk2H4+9BtQDMxg3lR1eFa11pPbUcE
	 enKBO1eOSng/RNHRK9djBZwACB4N/cUNY/0cRx932CvoooG3djViti64acDlEbsKuV8r6
	 nXhuq18UcYEzk1a/3kiRKtLBdpUO5zKUCqUTkqFCyIQ/LJcC6vzgbUPc8QJyufo67XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
	b=tGi+AaD1dW74FpilkKMaNAlb+zN5TeLuSFFNl9FivMRoVSLYG7ON4/AqfgnsizsjP9tM
	 jxis8WiZK6GjDl2uOGOcPT9PShgRVNMbAlzDq1Gp/k3VkKCKkdPV5BJN7P6Vb5Hc2R2mB
	 461yA2O2j6nOeP9Zm6AUcREWY2cpvPnwuZovQf+9xPFVIpyjAx3WtGmjQr0Bd4Vfmn9YJ
	 qn99PKEQH24JIWETYXpgCbf931xQmHkoJKjGDT/PxJZb4GGUe7kYEQNeSYFmfOAc4JO09
	 81NVL+M2MaoB0gc96nB8UBtcynVHvmkNbMlQJlSxCMG7ulR10JI7seU8GdldLyrhZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C72606A687
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 14:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C72606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY5w3784252
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 14:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=; b=eRSRWBylViU+QOC2
	puFEJEuqVW0z3G99xXr1Ora8rv8q6ruNsIKA79E5gsBIWb4AFGeWufSxTGuznuta
	XrMkP2WJOn/TCdkjnQbZdNTKDQoeLA3IfpH6j/4uKAHGRhHqdxuAym/vs90vHRFC
	sMLf7XHP/quxSB6uL31VQfkiFYg3n/6GGw1WKFpT43l7d6mNwkYUmZV5wONVZskp
	u8A6PprD9KIxucd3CxpLnB56SVSotCFaXpHDLdKxO0zzsP+6YNGy8uqbJ9S9qGU5
	rdMqaB/c/z+shsKt3z6AFkAHGPKSoNSkLaqE/ftfvr5G/DSGZc6H9zWZnzjsGpVJ
	k0JX3w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cns5rt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 14:53:46 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso24099495ad.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 06:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309625; x=1796914425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=LNP+MoFyw3gWnz3eM9aRsCaWycZAPCT8Pde8kRUeDBQAjJ3tYqiWBy0vG/k4uYZ7TK
         /Wc3d3gRIAytI/uMycN54Hb1soIQaLxXpYU7hF+UMhX3QshLDUeF95zlgbb66wH1NatO
         +HoHSnHFB1Xc525oGz13Y/zAgdl5Glte3kBVdvDpToRz05ruxU7iPcHBK7CY8h7UB9Nc
         xYXfuqYuSyXnN3h8sY+QTsvDy4V/+1ZINCUGUrlBcRlylmP4tA3FjBPWLPojRQAd2GGQ
         3ZcAVUOiYVyZ9KqpZbTPm2Ks1ELT5QicF8iHFadM81UDr/sXbO/eZ6PIn/braOqSnrZh
         rzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309625; x=1796914425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=YNpSMtoRwcKyeSLj9e4s/eXkb0RxLJPOuQaC9fG97WcQ8pavTzHV9oaYBIGSvhfsVv
         YeXp6P/80ROW3ytlesEO+vpiiSfgvVOERphfMDBX1XxsDFxsnkXJI2wXV/it5EAcoMsU
         YYXb96aEdIIj0zUwYz1RA3t58XsHRBz8lrV0mkerxXp2FPKOkixPFNhd+0leY17AXiSj
         6enCguAAqFIypffeggM2caZ/hNVWewNhNRe7/2CROP4C9eu8agi60Q39luJ3Om/XztWA
         C8wUH8pryaovfVtCArxJE4a2S1UpWyhFM8Zq6eHX+bRbSwOpdX0MsmKrwjH5Y2KU1vNS
         NRmQ==
X-Forwarded-Encrypted: i=1; AL+hErG500T2VaLmGYYpcZJuxrGnSV+y4+rmbrOU3IkNKr5xZJ1htBkCu8XdNc0CIX3HvjaTusr8by4OW61BxKUl70nH@vger.kernel.org
X-Gm-Message-State: APuU4Z9MQuhFLqly6KyHf/WsMsOYVdenxM1GzwEdeS1zUfAQSCK9GIS2
	p8dN9iC5uD332lpJhMHOAsxGH4Jd0yt5gnZgrTbz9k+njUQVGnFagKuIHdGMAuLQfmduajRqIJX
	y7NUqaF8QbRfpR3mmxGuX81FL3jFgj9SKSJVT9UNSOWd6jMwtoj39r2xEOsZeXcRdHUgonSLX
X-Gm-Gg: AZFdTZfI9uVa/b7zzm22Uj9DzKerfGqN2Eqq39vk77yZv7Y6ZCNBzspNR/HecHZjsge
	USDmZ9h2iOeQnAdAi+C7r1Nq3DnmnoSRbUKiSfj15nLUZxq3EwrS5B1zVyCe68+/0oEb/PoV8Wq
	XU5OIz9Lmt/IPd3jDmVslDKGngKr2flGfRtTBQFu4a2j9LvBt0l7tuZRFL8krj6iCCsrTn5zUEz
	QDFvC0/zadcEMH1SFAEEk7qiJx5X2jKIjnbV9OeLrWWqle3b2aBdfSbOZ3ANsDBKWbcMTUUyRQ3
	Cn9EGuhBge8+7Z9tZ9K7a2IjS0jSDNajbdY2ueOWehsDQ9x0+lultY5pYLRnNIqRkd6GPkBJd2z
	jH0gwZXj+HnR3US/QZNGHBFQo+3t1t1sBULrFO6Ly24YWvRoZCe7lo3lGXV5Q8MMvFqkAzF4rax
	r2N0fizRAa5w==
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435806215ad.71.1796309625249;
        Thu, 03 Dec 2026 06:53:45 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435805845ad.71.1796309624695;
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:25 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: JWHM7e7eyMTEEI2iM8MPl91MHrwKFsuX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX0eANZGewE0/Y
 2DPwtAHnMbcOfkadCiiWs4KXWPj5cy0SLlpE1ScVNCumPnjHubdSOfnSP/QpVtE2jDlINNWkdLy
 HWD9Q9ItCvicvAKEa+tBkXx6b8xvcew=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b11827a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=GLNDWE5X_zZ5THuBk68A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX8wsQv2uoEJVB
 J4nyKK6PHJHdXYKaUK+EkbjhquFO8rRU7P0ClTf67yTtkfRAVICSirwqYPgU5+iKQ+ja46QKdST
 3814OrGqGn0/JdCFhn8YUXSB0eBeNS0tBMoUrL1Nr0ZMXxornjKrxgQ9Yy8iucmIniVMNMzTTg/
 s5VdgVfI+t0BnHVt/Jh0vzfFfuFuY6q7fpxC3IUl6OIRNi3LxHjzjmocEVsn0qRfprVxzZETCwe
 FKuw9Oa1xooLNf7PI9nHFKhIy4bpTC2/KuxHjVKzLgCuOhD1z6CobvplR7BtsneLAmbWqNmm5qv
 x6JY9vGNdWGgA48Fx3BFKG6RW4qV6GSQRS82xWUN/ydOMIBofPzq7RrYFDQU/9xvdsoCpxpKCFu
 lTgIoDp7l4PfUUqIned3c2x+qyOsBAOjQ/jFW6w1gYAx1IJhL2DnHlornbJSdymYGqILUGaU2iW
 G9L6rPpjotYDiVH00cw==
X-Proofpoint-GUID: JWHM7e7eyMTEEI2iM8MPl91MHrwKFsuX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
describe the firmware streams of these remote processors as well, just
like the ADSP, CDSPs and SoCCP already covered by the overlay.

Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
apps_smmu_0.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
index 50c5057f6683..cd6a1531b2f2 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -10,6 +10,14 @@ &remoteproc_adsp {
 	iommus = <&apps_smmu_0 0x09e0 0x0>;
 };
 
+&remoteproc_adsp1 {
+	iommus = <&apps_smmu_0 0x0a08 0x0>;
+};
+
+&remoteproc_adsp2 {
+	iommus = <&apps_smmu_0 0x0a30 0x0>;
+};
+
 &remoteproc_cdsp0 {
 	iommus = <&apps_smmu_2 0x0360 0x0>;
 };

-- 
2.43.0

