Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360318;
	b=O/vazvi5YxrKZqIS+S/IMt6k7X9+cYuYqtxzmwreYdMhdSmGhvupiDrS2MpSVYXbdUB5
	 pkdqfJ0TJU/5+J1xz6gPZuWcxmCfEaEPqhGO6oGw+JI76FpaGcg7SD2iJiSu4Id98D4/z
	 25mCnEraY/MfqlROpeTtMF4i7XxUodGlhe+HcfcCBfc/pGC5oszhh2Gsn8xDUgRpfPyvG
	 Xjr48/D+r/BDg1aYfkUQrKZ34wrrM5SWlJBoMDgFM4Khl3/SCUv24PjTI0oPsO+ppp04u
	 foRxcl1F41w2tmDP51Emjm3+Hr0aSzUaamN5aWlVJfhKCmD8B8B1O1s5lAIGIKeT+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
	b=kUC0J4eOpUSadIlA3kqjoQBJJyZHBjft29YXeNmKsH5f73XHwXqZnkTeJADeKKxIg5xI
	 KuTsqVcGWRN/EEucP+Kxk7h15ZtQgOmFbDFlVLLt1V3dLR4+dfrCJa1BH+rzprh4bFTRR
	 jyzeE0aebd5qqC/S+fxXMwvPRbFKqblFoisiZpTwNvQc+io3MtZ+vQOkwKAz+8fs0sL1U
	 dpQCGVVFn/6l/pXSnsmVbH3zsSalWrMswOg87qm63RCbIdAk2pqNtqMYWGNSemUTqYt9Y
	 ZVNi3EQ6txcx1E7Rc8P3K5K2y2/LvDtxXq+KCkQewojtUoLfvJ9E2WTFCIHb2bfvD+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/0YueSc";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD9C606A321
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD9C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/0YueSc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wXOV1322903
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=; b=NVXIg0XtaI8sFV+/
	FdHJsBGIVFWWJZU6O2Grp19EAqx9C6ZaUgaaqQJP8HdcKC3ivBw9WzVyv18c7les
	Bl2518OgE0UlE8wgrSP1D409lVOGLcCeVnFJ1MMVWpg0HMMOIV3zrnmBlORTnoXZ
	EXSOzrbKizfF2akFJRblZeFq+DFRjkV4KqCxcsxjlQaDoV3dq3Nr2XgNILhVoWK6
	NspIKkDa4k21/qwugieCnJk7mQl/04VvgFNCek2BWO0s3/K6O/Vt7veLHbxJ8N1B
	fS2PxMv05IEIKF9QC+OQyy389j+A1cm5tHUh36pEibUzxXtRPLpW3VRdAtzy30Yn
	/rTYpw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yj6t8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so912600585a.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360317; x=1798965117; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=V/0YueScMGDyTwr5dGCpSY/EFVkUM0gNySA3gZQICZ6m5smmAsKRlLkrdzfXvCykhT
         F3Dh1ryq1YH16I260iYZzKkY+S3TERRBcQ6YlIb1vrIrxcB2bT+cbL26sdQF7bK7oljf
         2O/m1wq9JhSWYYpR/QwyBRJ7UQPV0gE4OFmjwTnCrFJKbX7QhsFqUh9IMVOkARjg0SHy
         fkj5oq8bvX511nYDez85hqdGZxT5BG2ZPUJkiupy/STnUFhbfAAkMkAH17aJQpz63kD9
         DvkX8JltQoABkUmwCH+3G0krsg4kur9b5k6cMuK5M/bfiCt7sYbVtt0zUV031+SUdxUn
         Zapw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360317; x=1798965117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=SgbrdfQ4hF4Io4lG9zouOoc5ptrBg3nFpjH5yOL9xaldGqeXerbOwnd5f0lvX1Cf24
         CwwOqcHijUurxVjRrxchL8HxeCJ+3ZJCaq7cqzfixlM/gzXUG0y7/qLAzJ4vZA3YKP+r
         rd2CfVwtWHpI6b+8n86SCOKi9i+mo6W4t3dXFGJG+7Pjeer+ZIAyq1JYOlEg0TUtJJ0T
         qE+4B5MBhVSHWOZlOIV63PwuGkj1BHHHGi6BX90nHYxdraQfYPPvaEL5Lr8bN2WCEox3
         ARgkF9xgsTOfW6L8Rtb+Z9wfsER9rCYZYfXfdbKfRmykuJ2M0ao7BPDuj/vZ34/70NLc
         t//Q==
X-Forwarded-Encrypted: i=1; AL+hErEnGIHAMK4JVRgv/eiTiAu95M42e0lBn1IanbL6INnmIIf0QWCdugWcnTLVx8fDCusO0vMdiEd8HegBVAF5lYUS@vger.kernel.org
X-Gm-Message-State: AB4q+uEUGq8tz2FyYzomH2Ph3GyO1CyC703ii1U6kY+cksxL8FzFK7vh
	f2lx5u590Yyo5Tnp9jDpDeKDI6IM93g1vEQTTFoeoEm3EbQ40Kbwu0y04G8G9Aq3N3bfYkF4ltf
	QogiyMsKYWKerArnuc+ny6Ky3+WaOgfV9lM+iGi5S9nPkW9MFQku4+76nL2WCcKJ9wvzUNgmd
X-Gm-Gg: AZFdTZenLz/TGsPhLJIGhhuMFgEIApfANoPbO+afPDlggUoHgANyxdrw3qgrgM1gnM6
	sYqS0jE778U20P73iQUxD35SmbnH6Af3YmoYvgS0KLgAA534lr42ggHdltBVcXoR6FUXyqorGcx
	0BqKY6uxC1Tv6Or72R4krU7YH5OvyaVsIIlIqm1fkCK5+lmXO7H1HJ8dK5PWGXWHie1wv8h/SRj
	z4FKs9qMVES9aWSl/rV6tv8qOJbMSdepXuani3s41c0Bze4ve/8f5fng/MJ6ui1LlNr23Jk2KVb
	50KdxF/PmN6V9hatJ0bxleJovnnNHm4Mn53KIWkL3NPQoOYaFLyawofrx5/6hUaT+EE/xWDANqM
	84U7ETumFMvDCsnN/Bb2/xFlmwfSz7bbR3y4fdD6Crf4xC4qEAYQ3fsbut47tJwSdOINMZEtx5K
	rYtcHy7ObhVyi5do9SXqA5Luwgh6LDVHfQP9gXV72qk7pRRSg4aKa0oeTM9HP/jwpHdAZ/fxmH
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923991885a.58.1798360316617;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923988385a.58.1798360316129;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:23 +0200
Subject: [PATCH v3 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-5-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1499;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=J9PdNyj+3tJ8UMopPcbGersr9b0fhplgy6ll9Zq/U/0=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bBmQe6n3R3WbMeUHAsXSHWkyKUM9dvqXNQBefbinfrl
 gf8W83VyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJdDOy/895H9TPzzih+K/d
 FqfvARNOp/79MSs4VdTYQjpQlZvlwCWzN24KpyP7K1UjVOpTzzDPmybiXZm4rynuk0xP7/n65Kp
 bd2Tnv7z9obX+e01MULaL3t+APqVp58KKDK+WKltVNRo/WPnNOPiYXafdw8b17zco8rw5L3ytZq
 piW+Q9b/WJ7B8D1iV3sCSfNX7p5JG8PU0gXb2Y2V/j9IWEHmFW87DU1adVZP3+yL88usXnS+eqr
 5cPq/zxW2YRul/F9UanjlG7Yv0kLakb15VuvghSWeoxXbL0WEPyqn++MopXo38taHWKY3tdvvLD
 9Y7zncfZ89UfXTpmoPyq5Ogc3kvi+nVp0yM/+s94xswAAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXwSKpxEFvvpQU
 j3cJpv2XrN7M9n6Xwo5sADLP0mC1jFoY+y1r9MiaeUnQZyynHJF1+u4vESGh9RuhSLqq9wVI675
 De8jU89eIpkoD+otuXSpzaljSHNt0Dk=
X-Proofpoint-ORIG-GUID: 9UIy3uSRkEhuAbNLqhZSCKl5ow2Y4Ffp
X-Proofpoint-GUID: 9UIy3uSRkEhuAbNLqhZSCKl5ow2Y4Ffp
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b30ccfd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXzoREZ4k9jZBm
 xRFxo97BSEVV0getzrbrKpYkAexKHeZgpMlrIllNSUksBMekdVndtWertlk7SJGq0Lc2coL2u+J
 23wSIsKwJ0MxzR/0iWZk76MSfqGT7gns755aOMxxKjg/8fM2r+HvnROtcvbM1gZ7/722wMFCxKl
 XszS9n1tLupFTxrpm6y57fE6RT7zj3H48FphaECvWCJ772RTHIP6LcsiKQEkQpmh2DcHgBgvniu
 I+VKXvO8d5NHbDZ3r/yB8z/41brjujcK+JRDP5430y7J/E8KGVRjxtJSAVm9XaCBBR31n2JJ3rj
 XATvx38le6CvJ51in1dTfENBdhNRYFVhqGYXSz/L7zTg3xj+aVVBZD8hPRGld4gnTmCT/pey+vp
 nB1oppo6eDUteBpPqr1uxGFK5/r8S2G9j06GFAduTww+vzK0AOZeuKLkyDJkwB+gQR2LHDKIgVV
 YcqTNu6HJ6ZiKxGivjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

Enable the SLPI on Primus. It needs a memory carveout. The firmware is
relocatable and the Windows packages only ask for a 20 MiB region with
1 MiB alignment, so place it in the free space after the GPU region.

The firmware is linked at 0x97300000, but that is inside the ADSP
region. A dynamically allocated region doesn't work either: TZ refuses
to relocate the image to 0x9c000000 or 0xfe600000, so the carveout has
to stay at a fixed address it accepts.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3

