Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360317;
	b=Cqi0A2G03JujzCdcNUSUTz+I86mawKaRamI+Y31nnJdX3jqfm6AX9u/cl9OkSOJAGMq6
	 RZRXhOoZ3O/PN7ZwKIuviZrVs6hoXUsT/wv/i4xACI5nAkstH3B9CxYc0lO/rjykBW8/V
	 N5a09EzyT7WW05QgQiQwLrGDht+XdWQ7peANhGqL4xWKYiaol9XswfFy8tMVvy3Agj+MP
	 KUk7HeM+L3PxeN0uc6ns6s+OTudU6akd4+AiszkmY8tV6LCpH1xUv3cVjwHc9P2HUhake
	 kqqxcMlWPrzsAX0CCKkXRCmmyvJJC1Xoa2O+NGmi8khAwFMNxkVhGZqBpkJyFH1CuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
	b=bupmbNiitdr5VXyEq88u0u+XmtCTgPSNsd2EpgOOj7rN53u84rmF1BtO0rgQ+S13n7zW
	 d42Y1btvtvCjuv+ZOE125co0u0sNh+kmGGiS/obyzOC46wnPD7GZPD3dSKvB+jXYD8nu/
	 r0DLYnMb6H5Iq7yAvpz1qis+zfHlV3GaGs2K6JcvnfGDcbRhi0IfRs08Ihmit3Th7sAOj
	 Zi5rIOdfOx2/NJA8Shg1u/sbq722/sOh+eadai9cof07mBUBCjsbWjgSwwF1NhSRvyZbk
	 SBUY5KUOgzZ9+ceQPLXDnaWEZScUPtPQlTdh6eQzoZfmOF9h2DXHFlCysJTlX1Z4mJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESlVAV0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED32F606A321
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED32F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESlVAV0+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vVGN1321323
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=; b=Utj1iJO5JWqzBzdq
	1ZlgBDb9NzdQoG9EqdLzdzWFISop1uKZbbVg+fMh481ttp+DD4Z0dFFC1iU/l0Jn
	2kkEpIzqd7xvoN5AUtvj8jxuMuEeVKbdDMsSTpF94ZhTx0mxSNE/IRQZPyhe0oFW
	gaby9JNr2YRdLmB/G1wuccqdiZPwptnen71EB/WnIX8B3x9FbxB1PCCkbh2HB+y1
	ln3BZBeAkzNXIc6jI042gOGdSH1F/LPHpASnZWK4mAldx3qfX/tkVxXVXfgXaydM
	dkFfJjoOcfnNXlPtWZDBv1ClYxeyrXfI29tY0KQxyT0ABjq4oHV1g3xRK9iB5AAa
	dzyD5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yj6t2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso984967885a.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360315; x=1798965115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=ESlVAV0+U3Y0d5NNuS+KR5hRxVgiAaGoW69FzK8f1vowng1Sfnc3R4qv9sMKtSq0UV
         UpDP1d8PywqsK6spkYOFFJQrjzzzW68zmmJ73Sx6Y3iX08o7aMZgmXcrFALiShavwJgs
         NRrTSqvBtAM4oh9e7iEkvphPJ+2nQL16l11er5PiMGReI+n4tbjBIclXbsL2t0kT+WcJ
         ShGBb6k79U51zfLrg7SbE5rM58iVd3M4jEMhCp5OoSfvXotzFirj/OQLPVCd1WnpHzha
         i3GbXPSedjGsyb1fu443RFlXEBhMKBnWiNZJIpz+AeOsuCNk9uoiuv05er6SZPEl+3w/
         d1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360315; x=1798965115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=uxa2nrMmHllx9KezgDHQYubyeayKbi/we0eKx+kbnGFJbbN3F2eFF1X4sVUNLuTgs7
         7yaYtKTkCevvhFR6Kl33q6yoraOf9j0hTXHs9ib3vcbT88T72GvUW+fCVTJFozxD589D
         izCSww84KhthERM3ntwfzHe2PCCdkph+J+zsGpZ6788xTGB1ZoOC7yIW15cfPp5DXW8O
         yxY5lyaWU24NVTLYfb2qLiS0oyg/bmB7lHSOPvgY6V/VmE28NGMM3vtFphdIVBdvFURA
         b1zzwNgs0T1qIr0basiJsrz6XscoGvYd1490cGnJU39KUq+Hmb/6wyK5LV6jALh/SOX7
         JP4w==
X-Forwarded-Encrypted: i=1; AL+hErH87c4vYpBORU8cwWfbbaoiUdy3BGDHHDX3uTzKWdcTcxhowU4B9XGHwCiGUX9WdTM4Pit8Q31svmQtcyzXvgYn@vger.kernel.org
X-Gm-Message-State: AB4q+uF1PA3ycgzAZQE6In9qdvA/JJlz9rTNW/m8Jt+TEgqRyXdKoGOl
	91wkMhz3QakA8mVJH9yMNtHCPbvz1+3zOV7kTG1GYM73DFipV2veMDYGjqnJMql4RYtKB8ZdDRU
	G2/XFtLFc8gSD4ulp9CZIsRIZYQtIr5tXh8WEVWJ2Haj0R30O96TQ+2PXld1Hdf22znlxuGfh
X-Gm-Gg: AZFdTZdhEPrk0mopxMfDRfC5XyRb+kgmZJIGagQzAumZrlelgFGRcoVYGJClqQbN/ui
	1JKfk0uBB8TXX5+nzVwS0Ft6VBq4+0uh6Qpb0H+URuXHGQzjSU8RF/CtklIgnZSBsl1YYd4ZxeF
	1Cz5WFh9rwUsXekuf51P2HI6PiIatULIqNJVimIoTx1K+0pGjpm7B0SbyJHOH6ZY+I6pc2xlwKj
	Rc0zbqALFEk30BFLf2Ajlte/o5PA5aAOhiJV36Cx+f/j6eKw8YPbu3DkASRymczQPtD7fnHLO9E
	LPyP1Y21sCaXUkaXWMi5dCYBkbTPa6JuEPulxeo4uCRyhFc1U3yxKBKPo9JyaYFe4MFygwd0mSm
	qjAT6NhQ6DRQr2w8484YRWt6RSUn0kXr8IqbzgXVzx5tAx2OvLRceN08ibu2onMAbQL0kYdQ/wp
	TwrmWXhfPTcmy5I2kIRas3t2XbK0tr8S55ZZt4HvPGLftdzZrTXbivTIx3QCs7eopf1n6Zw6wy
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014918585a.0.1798360315073;
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014915985a.0.1798360314586;
        Sun, 27 Dec 2026 00:31:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:22 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-4-7c8e1e575302@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3026;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dz/EVjN0UIQNbHu6kbJ3GeWtMRWd7yXjT3ytbPMwE+s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfYMER639FU5jpdJOmSMrquzcC2NvJfnsOz
 9otMXESVeOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1Wn+CACuUcbpKJA1SIOzfg6JOkw/0NQJz+JjaPlZOnZtkAhvxAKf2930idorpbXhqUjkqwt97aT
 lJpxQeSGmfbEFPttQig7/rb5ztS37z9Ktredie4itTI7C7nLczkC9PJPtgalxLZn7lguwC5OCId
 2LPNgkhEmv21H/sO61IJN1bKH4af/R1qtHZ8LKynmg3Id9l76ESYy9f+LofopuUS4Lek/etxRSh
 2gab3L+xXtHUSE3iIX3/DGQwmYA5CWtNgPh+51GCOlS3ThKPRwld79KQ2jNea01TRPr09mLgBBx
 h6BCeGygJ/Ouz/9EmxPOiAxpZ1J6Nf4KQBfbaK4dU68wpOud
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX8zsnPuItKhUC
 KczySRaOyGK6SyWfOxM5Gtsg/nf110plldxQCPOfnnIRKwN6Z5IVY5UyeedXEA5luABbVI7zsT/
 LVyML5mGQv+SyeFe40927ufr3B1qdnE=
X-Proofpoint-ORIG-GUID: WYJrGsiTghFT4R8PkUOXp3zplpOt6LG2
X-Proofpoint-GUID: WYJrGsiTghFT4R8PkUOXp3zplpOt6LG2
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b30ccfb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX1x8jnuy8VuTQ
 9Y+abEOAxci0w6kYMv3DEOpdVIKb+EnRW0aaSsOyRGRaIyECMiSZzCWvr2j4RT0pTkhHPdQoeS4
 /GO0/o5z7ihaVZQ6BlUCRpM9ftdx7buy+SRI7sBjnj3ddD94/DaSIeCwejtCYotlKDOr37w/mcz
 BsQdh4CGVnIJ1E9PlqG6XKrrMk92Qb7Nm6Wd+JSXesqdH8zba6cB9H9GtnPRvuKHzWSjR8FHDTJ
 UVxAoItl3awUxH1lJfw+qfuhF3pEoptT4fy5e2kSxThhiqebb/MNLfa3DtYpPkH5WoFBO6J17Wa
 gLKwtXAvOSKR9z1upYyVHgOPyWEshbHnmm3dPyd1k5yN1FOteIgfiv/52mpFfWKbX4wIavTaldb
 wdZkOOx/7s8anptHEOQzeR8cdjijOWzaio0IQNSZILHX0E1oAwH4RnMy2eLKPb0uuzohA8NeCoS
 56P6eOVL9MVXc1Ru49Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
GLINK edge and fastrpc compute banks on streams 0x5a1-0x5a3, using the
SMP2P edge already present.

The address and the coherent compute banks follow the downstream
SC8180X and SM8150 DTs, which place the SLPI at 0x5c00000 and mark its
fastrpc sessions dma-coherent. qcom,non-secure-domain matches the other
SLPI fastrpc nodes: without it the driver only registers the secure
device, which the sensors daemon doesn't use.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 68 +++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..536309f11fbb 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,74 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4040>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx",
+					     "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3

