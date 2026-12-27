Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361226;
	b=ZEo9jFzKY9otxdUGDlchzzdpJHJ4DZfbgtjL+3ZCgodjA93iQwgrfeZwBnI0t5F6CHBb
	 2kZipf0/xx+a2sVEShttztjAU4UugJ3K0IL+4+sl5H7PwZzHFrTFYaW/2riUhaXjZlkCr
	 gdMLihdHmgpgP/KlUgqwsyDcX2Z2wTEtJXsuZ54cuWLXs41qSjW4xjPvCWWQN3CbBTTzl
	 /fIQUcGRYF/gpAyft9qWgev4LaruRMHtFd/60lgNCYGi8u7Nx1jt2ShPxV3y71BqOyqaE
	 6s+ok6P0swJH17c3KzCnPeyjrnsaSd7ia8+hfp730zEf81aybV9BHQKkxDJnO7+1rtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
	b=pBj1TkXpyPXnddHdiM+o7Lb10g4jrDF0B6yMoSgyAIWneGm/OmCVnGPp8HrWyXJnuPiB
	 9+14kFgpTPdBD4+GhciSrdu9pHtV4Q60verBJLeIPIw/pNQsS8bGUF1fX/aNWgq8dYNTk
	 MGXxpOnG05Y/5qp5oAuucb3crFdPD3+2xFYvleZstduMTe/q9ZEcnVzBRch8ecs8rvhAz
	 AxAxuFGxTkWTiRrmvItLSq6CN42D8mUqsNLmZUXC+UuUuyFc56e4Q1HC3aLDBl0u6P5N/
	 74pN2VPlh1olAOSa8McfRq/AGtL/xoPh4igERQmVFuHoUaj6pW1FnRrASNYtLJZbNCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7FQ1NhM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D44D606A320
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D44D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7FQ1NhM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vWKp219332
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=; b=MYcUNdG1jK5mgb3J
	T/GLr0iGc+CzjRpLPWevcGMstifMNrhaLUKHihIY/tIWEY6hm4igXLnx+f7G74P1
	8+coArabr5ZkKbmvVlBeslDKXmBN4rvHtWdLJGFcwOvBI0dFrmOJwbaLcxFk6Bzn
	AQOHNjSrjsB7kf0Bj94FNCFqJKOgFlqiR2pcct35lMLoA/DghgjEhBXzH47HfRln
	vQlqNIOtxm4+1W4tw41Bcz3YsfUDUn4mSgZOCbzNjQCkCcpbP5YwQsbTrcG4MzCG
	6eIdrwicV5a3kQuXyTMu/EI4FUYv3G7C7/lxUQfZryDxCxj8u5UyG3hlkz2cd/HC
	Ymzhsg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrj9t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso726933585a.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361223; x=1798966023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=K7FQ1NhMYzn3Q0qvYXTllXvPYqURDBpkteWoqewZ85tPk8mXlC7gY24wlO4UvUJK5H
         TyCjxxYXHHvCEYGdWwaXa1Io4PkqNhkSnPDjYHHaAfBV97LhpuX25N6xSjplqx25XXuq
         kdxkQkYMZKXLOFJFFwVatdDBh4CjaWivjMJ0F+rExaMh+ZED2xD00ihjx2h0aNlkpeLG
         Aa/5IPkZdBVqfiQ8JCsTWmJ4RcXLoRe8nZ4/CDk4DwPEhoX1gxKWIoud3IskCTgMs9Mg
         i1RLlBq82SVd2hj2uP5CXy7wPF1PD5J4xns7aqAlcPStf1ZiPvsosAr1Jyc/C2axtoHD
         nCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361223; x=1798966023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=tnRtfm7S+j427jjHVVNZxr/cHnf/erxmxgzov8jMiARJ43tJMok6DzrfvvVaI+D/Be
         1+FRAGJiE6Dm4TGYxDI0izYCBwOKaOag2GTVpaZ9dXAuveMNiI6OzqDxwSqd+qVs9fm4
         RHvUmRtaGQzvSBF2Kd1cIf699F+fcWS1wvDczVM1kJYMQwcAU//706771DhodjwIoWhR
         q0hOO4QuSU9G9Hc52I5jVJOkujGY0oQ5CqiUPqegdp03SVlGUxXVg9ajvWHYRwj2pXuv
         IGX9NQILbjUHa1oRERxi82f4VVUsuiyt5gjunaJXGkiR1jC9nfBkFf3JzsYR7R1Veghg
         x7vQ==
X-Forwarded-Encrypted: i=1; AL+hErGAQ2QjMa7kwxOzKzSuuNHzhaSykFw5xdnk+C4uAgqJMRSsF9l7UcGlbh/zNUWZyH/WwlAL7v6ejHp2PCB/EZMm@vger.kernel.org
X-Gm-Message-State: AB4q+uHZGhhfOjdF7Qoyftt2LC7cj7it44S4zGRoBh2lVyQ8hXj9m+rm
	qNfPA3PN9K9rD8+M+X8BBq8Q0XzBlLBDrxwWEXXpqiXSYf1+q6wzLb3XmKkthYL33Bkercg0g6I
	4E9yycdJFOY3C0r+wDFYMB5JZksS0pGUtJHaIod5jFftdPqYdAbP3qHaPL1gTn9D1LSqlihMK
X-Gm-Gg: AZFdTZd4d9rR+UUeqmiOgQWebRRGcPnKQZWie+Z8Pbgzq/8B8glYI7LyS4XVSJ+ksRh
	8UT1dOxhxhV0rJE6Gky//WXDNwtJdSD85RmMo2NeYGtR0LDm2lIiMdEB+S42GmqKkVeLg4o0WCm
	CyfV2L/tIe7oZ94KHqDZIhDCquvySNV9uMmKy2in4wOZNDcR6FtJvkMHzR3UOnQUnAybTGVjow8
	4Uoc0He2twc/TGiR9THDu2HSUlGnUCsuCNcZxIuhz041rDNZLCsLOHyotTb5/L9K2V+TTGLeRIL
	/kCikNuNY+++y9lvVn3e7vgbQdLa4mSvPYd2X43nypDMw+POPHdxIvzYOaiNNRZ+cFgH04W7qWl
	Utc39mOK8xPxM8HRInSkOFNpAiMV0uC+OdTC6z26lGPw0wNLmlzCyVnSsXQFwHGjVW3WQDWmNYA
	kkr4hfFqqSAcGYU6Lm+SWyy2WdPu7UAHiiFaOGwjNkPRQDNHQYWyKJ2ej5xvKq+yXlw9/Q+MPk
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927379585a.58.1798361223505;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927377485a.58.1798361223084;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:47:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:35 +0200
Subject: [PATCH 5/5] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 Describe the IMU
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
Message-Id: <20261227-sdm845-imu-clk-v1-5-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1525;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t6lX+bIVeaKJflx8MaP2ndH5TmGqbSdsuvFwa8NzaUw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBvTqrkUIVXNCSBkEDL0MQ5xi73sQsllPH+p
 sUhD3LPnxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbwAKCRCLPIo+Aiko
 1WWWB/9ecyvGUay6+ZkFP5PE9aaiTyAqmlqLc2N+bFLvKlRs52kPcLkKfScviOhLt+TSPSWUr3Z
 Tpbxf/WbzBzejXMyGX3hd1EglzOQnLMAz/pqp1ApAujoL+zFV31uosD1NJSb6lKqImTQutw3VN0
 XH1FPvvEPtXvER7ayD+o8Fw2jwAZ2WcOxWC9nS6oHrn20d9EwGPcETnyt+NSo7P6Kj8pOSXJ4o8
 ab1jJB2kYikEkG5IzVLAP6EnVWb6lbm6Frb4x38tg+hgwfpFozSGr2ODv4axKWcMhbRWIMlcR8E
 8+vPjApyhMZHfJuaTOAdULNAPdZDRbX1FiNJYnGJulfUyxfT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b30d088 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=9CCvu4nUjUr5VqY3dH0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Ov9zU80nWX8vE9qQhAaWf0xZh7qqQpxL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX6Hc9j5S4iw5P
 CZ6H4a13+drL4u0jDBc01w/gV3v5VNVyE311BHcCowDmpZtPezJ8yv3OBTbMTWItUZx7ZxRIM3s
 RtQC0ObVdQqmqJciYLTkUC8x96//JbM=
X-Proofpoint-ORIG-GUID: Ov9zU80nWX8vE9qQhAaWf0xZh7qqQpxL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX+0L7w8HKGpqI
 8rVPUFaOGgYmzR0k0z0JxcF7VKwGZh9K74GagTNreX925+hsnHcdk+Xydq9TYiLo8agqRSWJPqS
 fLwwGB518Pb5VZxJEgRAmqInDRDb0EwkYiz3UIIphtQprJwhfXzVRXQC3Ivs/QQrR/2KCt0Q8g5
 W8AXJqGt/D8l7P5ctbnqaV9LLY49zOpJSAnjRawhZeQT0DaZVBhieKvzKqpquKhJHr7C4ypKdJm
 659NkaFTcA2NiJkN9/B1HIzEzBA3VGqSXoIR5PXNXWXfWqpna/zwfE30Gep8zrisNHfZtoCJzeX
 33vXnmx/ed9qy8F2PDgZRgHItK1Sn9OfZRkYPd37ztO7yna0wys7YbWg8XZtPj5CTmB4cwP/jrq
 DTxJa1SV7AXwAR/wk1vBCPDCd38PG6iva0m2lTKttCV4ofSq+8Dnc8i7hQ6MdirPpmb+E8FVPoA
 La+Y9WatmKOU+QQDfVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The navigation mezzanine carries an ICM-42688 IMU, which is not
described and so stays unused. It is connected to the low-speed
expansion SPI (QUP SE2, chip select 0), with INT1 wired to GPIO10.

Describe it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index ca47ea5d91ed..80ecfcaf85c7 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -8,6 +8,7 @@
 
 #include <dt-bindings/clock/qcom,camcc-sdm845.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 
 &camss {
 	vdda-phy-supply = <&vreg_l1a_0p875>;
@@ -80,3 +81,29 @@ imu {
 		status = "disabled";
 	};
 };
+
+&spi2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	imu@0 {
+		compatible = "invensense,icm42688";
+		reg = <0>;
+		spi-max-frequency = <10000000>;
+
+		interrupts-extended = <&tlmm 10 IRQ_TYPE_EDGE_FALLING>;
+		interrupt-names = "INT1";
+
+		pinctrl-0 = <&imu_int_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&tlmm {
+	imu_int_default: imu-int-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};

-- 
2.47.3

