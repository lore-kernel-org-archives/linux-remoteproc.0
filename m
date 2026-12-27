Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360309;
	b=Tdv1znaVkHUuiQHftW7J2sUD/e95DODymoDPwhVg0TQUWAZX8sNOFn0LbPkxlgYLkyQw
	 VfA2K3Sx/xpRctBRj7uD2ZIMQwnQLubHUr3EdrCToLYJn+mIo+0coHNxIMCpQLys0PMSF
	 2FsAK0tynQHuJdqWcg/Q2VBKC8L04BxS4/eNuvUD2zV81DI6XbRkvOqrEInqzKS8t8+nO
	 52JQIWbpU76s4a4FtkuivqD0t/4qbw1AKgBS2C1qEGq726wPDMkNLW4Ua7mTtoOclQs/p
	 dZt8egA4q14H1IBNGxipEqQaKk+8u03vldqePF5KVFxn8xtQxR97UcIo7qIi0JB6Wdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
	b=feHZBH5Pn22vw9rGTmiHHcX9yPPqRNnrNkLu2rub5ZsR/VrJTjEWuLS9Eixv39Bs0DfT
	 dWT8+Bvx4K8m91/eMqEER1bWg75aZOv+LSNvzVcGixifG98fx9SziMnxMlRxKelBHfnhV
	 jzKxruwjeOZM1PY2K445dr+kdhzIhyiIkXZPm0pqUF+3x+MhgokFxJGDuqU9iEBa8R6JD
	 l8V/lTF2PZuFYajRLVECUKgoLNwPXKNnjY9axVxE7L7B5bOfqWgCwHT1o+opqLVPzP+Tb
	 uVNBdsU6RqfViTqUmhFg3rMvxR4bx/O4R9O5qtSo8Zfht5JVo6orXY0GIDQ9cdjluAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIC30htv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A47606A33B
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A47606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIC30htv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wWNV574925
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=; b=gY4avGlVamyRAL+7
	L+J7dHEKBGeU1uIxnoano7km2wabhgSG+JdE5u5C3kWJNvqPRa3DFQLCCqx1uNws
	6mTitlksqeUOfXu17jzL3H41983MfZp96riu8RfvO+tW5AEjo9UgmFEsWtwYXNhW
	oHnw2bdqAvFUX5SrnIygXBlhna/M2Ntg9Vv3fnB1az7j2ezLfKxBUq8i1jI8F7bR
	dOGX/F2IAE7uvGlZKnLVtwJJY1P2FUqGYzmLxwn5vIWlOTBSwMxUh6J4TcDMI/aB
	JBaxWPXwFoQknkRXNM/CIp2nmrZj/E5gsPoIvnizr/BUvKiE0j7LbaplhJMSUZUS
	2f0keA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6a880-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95452706a02so510059785a.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360307; x=1798965107; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=bIC30htvdlCR+Y5m3mGj40y1pp9CkQqxJ4DjiBHbBHTp77JV5yJduJfSUmB9vE+Law
         OfotN/aHvGGuT6IBKckv6S9JBvDTZ/Z7AED4haqvfPspRf+4EvCoQFcCBaR5f1d55h+c
         +6wuofOFLY4H287iIgQJnX1iDzAAM9VxTgG60g/UY/59EIU8CmUvsw+vUyTaV0r3yXu/
         A4DxLFL1qeRXNexJeSPP2/Mm/TAQnPLCGcYHlUs0KVR0otUPUrsevzrp/jJFpA3pTjgP
         u3zDOhNczhjNzgaP3x7TLLm1MKM/5VbZrZn9ZdKZ10e0rCuogd7E8ThVg3c2IbJ4z95O
         modw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360307; x=1798965107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=gRkJ7+SmXe+I97z/4xBLHqvhPa1fpRvttUWuC1SNI0dKS3c4RGvKeo9khJ/R9564AF
         lz1QtbRFAYL5bP46RV9VdEjbQY8T2Te37xcN2NNiPwY8my2oVodE1geF9YQBTQ9arW62
         mnrUETjQVkEvUZFFPKlFkGr8vOhdk49E8bq5CzR23ZVd/60Pu+ymOVlPQ2iSgKelSoeL
         /HD6bRbYzMpyZK8su0+qVN1ZGd/jvgi4caJJ92UfvhEzerm/3o62pccgpckpyfTNof6I
         ir5kF7jCagCRrJH4TKbIIb9cMek6xSygVRKWHlpE2Hffaym3h01nwqbsXT6lqn3upFZw
         Js6Q==
X-Forwarded-Encrypted: i=1; AL+hErEjvqJ2+HKL8pDSjgQbdaCIyXkzwCd0cc/FHsldZLngQR0i3giceghacv7FcVlmoUG0fVwr/eKemfVuvxS6KM2N@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2rw/OCnewOk5MeduOQ5Z/yRdQPVyw9tAwVsGzXvRsF5Iloq9
	Et4f9SrLHhkP+g0dIdVvWC87ZDIO/cZ2fCSbbcsh7u/eppZy0M5gD7YxG5GMrZpqXadaBuzmhqL
	hZy3xuQqMLhLuGr4bPCppdyjpM3hIujdXTFbxDZ4Xpv9LNQgWpz3rn9OP7wXwgWsKUz3vpTql
X-Gm-Gg: AZFdTZd4Tz02I9TIedyWOrUNw56Ezz9mSMJRtVX85wG69+Db3F96dFVsAhKGU/knXpE
	88AEtCosQwozkvYnH0kZNaqS5LJKcEkmNlWw8WY/Ref8jDMWK+LIG4CwAQlBnQGZmHr28Hhaxo3
	J6WObfjg9SkkkDQQeOpr/kEVCzewUdwr4B6hzn2unsqAK+But/Q072FJHxvRpV948LNNVknfEeh
	07xG4qR2Ml7pHN6ACC03n6QhrJOzHbc59vhzswilUkhMJE6Hedn9pllWRXSeUPNTmzrsLyUBcqY
	658MmQ8CbliPhrUuJyk3DqwGV1w65RvUg9KJnbOxhJnQ5VnvzE5KHAXrbo1KoJBqmkdHwTZ84Va
	8ilZe3saXJulLcbIJkJnIVx3oN68OWpqzEK8QbnTuid9vcByCnhhh1UiTubH1osV2vqGhHc3GdW
	kPPs+f/AdztVYnCyyJYDr5m0NseAsbV3eKl3aVKudwS8mPfP40zga/EScj+4UvOS4OlLuCu/Cm
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095072685a.1.1798360306616;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095069685a.1.1798360306117;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:20 +0200
Subject: [PATCH v3 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261227-sdm845-slpi-v3-2-7c8e1e575302@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2574;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=YWgcI0nghwSxkPGO/3G40g1FH3XJ13FMFoGL9/Qtujw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzes1BK6t4dXYOXZmNE2rz5E3NwEMCV4fhP3
 efVHfJHQ/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3gAKCRCLPIo+Aiko
 1dWhCACF53fWqTAFoU7+EyCuDBAFIq0aMVn0kuSZPaOqvIikEI22tVAN/NWdffw1uYoCBtTOrAn
 1F2oK75I2JSftbCuF7eGkWakry9YyW4WQGFLO1Q7TLJ2UsNZkQynFRj7tX4y9IGsH9CkR6j8/Se
 sLLffVNnSU/GSMrduEseUIC3QHAb2S4VVluFf0sxbyeVV0Em8YhGpgkxh1pnqTavOyQfK0etI4N
 23JrfM8Y+rsxIR1lM2nz3TZnrj6XDkWw57MjRnjT5cKVSY7lzl5QBD0CSp0KRHsxv3/E6D6O1YO
 JeAfqjIwemEnVb0u6liZZw5CLOV6Zmpy2JmrToOa4gMD68PI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: ykf9qOzYztuVogIXpFIda1y9tCNHx1YQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX+/q46DdoVrDv
 QGxCOmRW+FB5xld0i/TBucQGt9N7/lxWDsrNDA31pkMSXZ9eV9a73OhA4CFd4m4un1osdJsfaAv
 cnRjPxE1uYb/hWPAhrxb4fGXuVF41aA=
X-Proofpoint-GUID: ykf9qOzYztuVogIXpFIda1y9tCNHx1YQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX4piaqkkE6aEW
 GobBuh2cQET4TDjHAMT2Jb27dPIVkA8/S85pd0jT9EWsiQVvhGdvXAk4H4/smn5I0SuglkC+kwC
 qVBq8K3vm8TAt7bnvmGtF1gUuh7pyr8xMVMxnvRT+0kbXNkjKQpf84xF/PndrKQFeHUgiVsGxzM
 fwIzLX9aXEYFlIHAl3R2t3BEHMc3zX7OH82jd1FNphgUKJ6PEqIzCQvD+0xTiS5BXMHA6uWoSOd
 UYerndsOmlr5DfvCVNBgbP8YbuVWUQY/VOmGxTcqplid0cXUxE9rtecUJgPiA6LmudIcvuxoo6J
 3gMv8NYScC0XWj4uuJriqly6ek3LU8gjF/HJj+H4N1WstqYrGMWDO/mhUNU2erfLsD8kVVpzQt9
 J+mJceoYmdrc3QusOIuV11zGw+d9WFvxHb9pDswjzqk/S7ynA5Kh5CQNM3kCzW1YvYgF8SESR/c
 DqcVtxlcPPMMVVk3ABw==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b30ccf3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270033

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

