Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536751;
	b=JJE5Zyv2c0qMIY/EClv0RlxC/mWC4+TpmvX3v1NEMF0mVaskl7E1bp5TGSnSMLOYOQ8i
	 ZPnkGVnFqJEVPOIeMnI+KD0cesljdy0fOseudXGO7scpKWhzO95QSq7IfvYdAZXMkX8Nw
	 /uT7xn1+vrUKJy6CQ9LUGgin0FlBfdoYVuL6Rw3m9yVyONG6jZmnkx4PAfvFLLstieNDW
	 31Wqq6vR782Rf18xbDKKg9AN2qJV9aJ0chsWsJBsvMH9qWHe+idOK0XPZfZKwgc4xj7gY
	 050arwOh04fSJODGJRumZbgFhHz/J8/3AwuTeabdeSPdcCjSpb+qW94o3rxZWXA7ToQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
	b=qKRCRofnLo1Z85DjlXllKtKzDi/QTJIGgb+bhj3k4FSFzzIeKg1NtF53oA09hv0npUDH
	 HYeEjeyNqhwKgfXS5/GMfILZzJ+tqjagDy7Wrp72HARmya5QS7d2gQHAX1Ox8KZpV85II
	 bsilDsw6vzPjUEpuIfsZPrsqazskPfHwmql98hv1NV29ApetemoBUm08yRFG8WxqdUlKN
	 uQIWHFnB6l7idHRQFHV2yt67I4iJ24R+sh7VduPkZcxQEQ+CVlITxj0rseVFV3seXoQX6
	 81ZnT2D7SMReVJ5aGzMjfTK037ZDm3c9ngHM7tzuhQvMriXSfLjgPTfvCYvnNNsF6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx+Qh5co;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB47B606A32C
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB47B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx+Qh5co
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbqlW226822
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=; b=XG8IzPU9ev5DQfCt
	iD/OrGC9ePSTeGopC7irIX+WNx80qsDuX639cEFNeV0B18WFYphBAQl586pPKFkw
	icXQWKO8U27rtiHti3NPidvFIDrfFxpXprGq8IeVUNfZG8B8u4ECmBSJ6ovEIk3a
	IJvIpvmydMS++2jYhJDPsOH2oAAk6Au1a8S2hT0bzU+RSrdTlk4hRW6o0SBp5M/o
	Pw5ppPShZ/q8YDVaIeFwUMw4/8w+UCbm4RZZDiTmp0NY8C3CjSkLXG+KxqMtLNMc
	LfjCnVedrQXyq1xN6Oy3inHBMmzPcqTjazv6W164Refb5ZgekF/aZYCjwohC4Ncc
	ZihGWQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b2b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so240850185a.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536749; x=1798141549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=dx+Qh5covZYNObEphC4OCC/AcsRXWrhCcMyqBLrsOMeYeE2zRKi0ldeg+gnwW/vBpV
         MJWnWhefcUK+IrJkrRMiaWtXTyfhTKkkWwPEjkhnhSKFaZsVj2xYvIuly8m1qM0ly3+3
         SpSdnJ0Jv9Ho5oyarfuLSLPJ8aFlYOKtFzHMuNky7q200uZxI32wKipA851BpHnvFOg2
         mH7cIZmXhRbmm4oPmJpi0ByysXgZMZO5JnvCL2dv4spa3avyLH0ugEXU9KOB1ESLXVCw
         nOGGtFrjdYgF55z67LQtB5w4LJraKjt6+XhzQ5z3JizqGBMZNf3Cq1HAU/ko4hK4zUq9
         S8JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536749; x=1798141549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=nKhWlV4DVlv86uvP70nbTLIodT0Y0UpseaZaKjahDSU56pxomfYNSb+KJ5LVxj7LfY
         uBw4MJURY4yghq79532BwB2S6/NfBO3Janw3T5baljvfpRCYv7Zb6KhLgrZ4jij6USpd
         RCr4jE5LM5Qdm55+UjOXQS38SB+hb38c7V4gXR5wgcj3+YElJaXn06T6FhweW5kLzZVC
         BMwlYB2H82vBRMYtY0MEbHxVJY5XZ0cXnqRna5+qjWJIH9qPBaF5IWGm9By71znydIK8
         3GNw39nD4GY4vhnoC/DitIGF5zMxfUrJu56foTGPT3Ixpdjw6ARaey8gsFyipfQrOe0B
         Ml/w==
X-Forwarded-Encrypted: i=1; AL+hErFU0IY7r0QIVlBvrS6eosO1LjjefIyjO1N9Poddk2JrTw2E6eoAkAQQSxr+Q6vUmcf0/ZCBF13DIiT9OqwfY0oc@vger.kernel.org
X-Gm-Message-State: AB4q+uFAKSUXPY5xHyTV16NRdODVaUQ0JKtvURaETaQfKIK6XQvZ5fr/
	29HhDFceOXRuGFOGXsfBpFzdZwnzrt+0P105NDPe5y56rh6/p0zXczMEWeZGzfhvVuBcIOEhZFK
	afwmx3A5luUmS5EngietXF3BUCsmbOqiuFnw4Ba1pl5jd6QeazBZIYzPv/oBb+aBIhys1rDj3
X-Gm-Gg: AZFdTZcasiMluMPiLII9SFD8B7RIojI1k6MyKcYCn/OSh68CmWKSdH5J303KkDh68DP
	AnnUV6pgJMysjKUvH6sjMLip2VMzxpiDukpN1/L2ajRA8N+2SnwyHhH0Q6ZRPBXsErG0yCPHf+0
	HiPAV7J4bhJD26ASOTznN7TpEGdfBFAwImQf4e6GO1LjLSKr99wBNonVzX719SbuMSsN9q8/FzS
	V5ZC3ePhk+qnSWmcF5pmOr+n3K6Ilo3s31FzrJHWqpzdLu1AIQu5JN+7g9IsBMKsyd7NyYrblJf
	3JoWCeFSl8blxPV80bzbmTbJDqJRGa3hdv9/qwPBpKAcUyQVaEQ68RX6myHhF7UbXvUuMRvWig5
	AOpdVTq8A2dakWsst9LqcHiIeirfxb4UEdCKvrHyvNMFX6pdT/57hAEP8Z6SqP0a6QTbu58Qrr8
	UdJTM8BxTzTN4FFiYdHJP5AF+S3iG4vNnVeYyjCqsIMDxGcexvmItfy87yhgFgQgyFXmEfeuv9
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418821685a.43.1797536749116;
        Thu, 17 Dec 2026 11:45:49 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418816885a.43.1797536748557;
        Thu, 17 Dec 2026 11:45:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:33 +0200
Subject: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym/dcc+rWMp58cOVAKedM0VthWj0XtcQ4l6dOgRtkqQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfCFsqhL2/yO79qV0bdHhCecUHUWKrjp+Wp
 JK7V3UyobiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1aTGCACmU8h6fJy5iYMeyEm9mUKjHZ2FdztKSCxte0lVUMelTnhRPOh/V3CBUB6oxh3+WdL/+Gc
 T9wJ4WyUgYxRDfNpYwKDqnxD56nA46fwfQz43y1uP9tUDJIUcAloMcLs1Daxt9BtZ5A4Z/GGNyZ
 OmYVJlMGBjR4XowCaya7IIwiEV3yaEqlAzlF17S5b/YfJ7hLQutQiS/ga7zH5RT37jlZ2dGvyN7
 7BFkl+5DzQirLxFq/raG4JyMh/31bvAosS8Qf2Om/7HPgnsiPZG+as2Slgfn/ecRusfvaCaMBZY
 FKFohAdfdedFxagorvcZT9OFVEsmRJgGmVJaQb5MYZ662aND
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX3q4/Jkzy/mVm
 /ZLWVr6vuKRSQmCzuNvV2E+d7GgUFq30I4NNWhqkLE6dk6SjOTq2d1GP3NxOzvaCCytxYPgA9IB
 yHD8Oh2LVswTU/z3r4kPYVUSp32W4m6wUlUfRzGOYion4Yj/1LfpcNhhCe97PMIVsMWrrV+ngas
 vcE4u9+BwlzYkU7oTWoYFOPx+LiJFgf5IZlv5Ox8G0+q73cdSHs/3Pa4Y8+2476c+/fYw4+dggP
 ZYmLfYUqVGwUrPeMkg4H7EquOCgg/Ht706FuwQhn2gSeQIyPmrXcHKcpJbepJmHZxf9YSrrYdkr
 9GnYs9FkqtxxD40OnkUTfqfNLLy0pxJcnVVkyAXQ3joC5WJUxavpmZkpqpeTgU+QEGv+0bo2WaE
 oyv46kZVEsrcTMlI9Rc/kN1LZi8qwtPb+NK5IA9uP1NCD9eEgU+QVglNP6Eq/0kxYa5bnGjIa1X
 JjiCy81z+pKV+w4wLtQ==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243bed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXxA7T5E7HRe9u
 VzE56BvYSQscAjzUDSzHhzeyMUZu92jp/IrAnpdIqFHmgOc6OzNiw3KsPk334K49BXFdukythjL
 h4jqf8vP5xOEMX84l0VxXt1yRKXUnMU=
X-Proofpoint-ORIG-GUID: eMwGAXpWfGHBiIoU6KJiEFQhze_RDuD8
X-Proofpoint-GUID: eMwGAXpWfGHBiIoU6KJiEFQhze_RDuD8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Enable the SLPI on Primus. It needs a memory carveout, but the firmware
is relocatable and the Windows packages only ask for a 20 MiB region
with 1 MiB alignment, so place it in the free space after the GPU
region.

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

