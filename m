Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536749;
	b=ukfOJAMfrXTIXKTd2MKx8eVyxNBLA1IURyOG9OTQg+stcszFqsxAI88ObxTF+hU2KKY4
	 62c1qN3gQ6NyrOWwunT3XbSvVWz1vKRkev7J3siynRitL94wyLbpU1A1+W8g2vHt/RPun
	 11g/LhSyS4a0W43eJEgA3ZCQMgT7J6GsyzW+CBunYIkkqDYf/XNLzuYKAP794Csh48VyH
	 Hl8ZDQHNRjoighcaW1A3UIMwNxDxXSnYYXzfU5s+gZ93mtLE06C3QSrkuwzrWM2ILRgFp
	 KBjn34iKv/66sjf/sDsn44sggIyFve5qVOcVtthpj5lmctCvMmI3p5ldu8UMBG59t/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
	b=iAaD17JwzlqDZmmZTBdL58Jx3Tf527lUIfbz80AyvEDHsgYMokbW+3qokWvPve8rk3eR
	 16yCjlUfLmdSaM5QE2P5aULZNTFWcF/DjL2S4c3xPDC4MlxBsdO/o9PUP+KLrF+qPPC7o
	 FMD6Fbu1cg8wrWvKZxzARlhgL8F/Qkf6p+vrQN3b5eDTpn/l6VG5EaYkhGiTBtaSUJ9yG
	 97xtEsNoxofXFitr4NVzGNSyilUbBJx6fNxDVp98m9EpeGi+KpCOMLAh0aspmY8e5Vxw5
	 si9pYaNkkVNpEdcOs77wXnX/gQYV8ijduc9rvufZPFgn5bg4K8M0uSeKdoogVF5JfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNEnh9vc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC06606A329
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNEnh9vc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbM2g392702
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=; b=LWLWj4dyAIwx9XiF
	Jq7mflOhlxFqwEFAOE16fQHwunTc188ZYywFP/R3W2ftUPXF10cKFttDxVoxAaD0
	v7Da3QQJgosGEueBCxvN6asdmgWrvgbnnX9KwfvUXG0ip1pi8YgK0v3PN8SMYybM
	1hz/+bmuuxiFQTti+GuXWFJXDWXvV2BMTRVtlvIWO2LJyYi6LDZqsU09dFQLa+rn
	IxnRmU5GiEUUxB9BXbm5/5gr3GgkU9cJkOEP2NDbri25dPjSrno+AnvXc8kDkoKy
	hJY+i2Z+Dhc6lN7Wk1Vq9o+3KdkydCQ7I4Sao9oX3MxtX0cZyBm/1paAGLzHmPYW
	36R7RA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkwbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94cf0da7f56so253176285a.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536747; x=1798141547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=eNEnh9vcnAiCFqeYtQiVCFvrJIgtV3mAySHipqHUdMMSNGx/FwmzyAtWEOMMrQuKlQ
         f1EO7Knm8bvGOhx8hOItmIzyPwA29uG4ZyQK2VBMjxzggFxl9zvY2Ce/eK1NW/0oyOvx
         dVYTLennythSIxrhJFoudcWGknxBukKfXW9WV8a+vyLeL+JzOLaDgY5q45ECWaoF3Hql
         gOM3V0MUyd9VXIA/TFlNNI+YilU5rBY9hqLVWg2CrktpobxfCGK7ldSAf4dP+RYwuYZt
         miVgRX7F7aEYOrJDeLSjNT4c9hcCG8phECeBjJXdmC0iBHkNBm9ghiDw7sMYgbYXWguM
         BTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536747; x=1798141547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=dVBDQWowqVFpMFNZxTahevbrQKuGRZdfCwBI9bvSc2inlCl3c9JraIlBbohR1SwhKv
         7eSl5HPyQhv2HuihQMWxt5LF5DFboJ/4VqrXcAemKN1J3a3DDTjy+7jqzzZ9SHH+uctr
         eIsoIC+ZXGOvYWD/NkwR0RA2dhFP9byWaIssFCTaPOqW7MLhC2OwcaX0BEc02xoqsIHU
         wPPaDkkxqofngALLIye+mjsfhIAaFE7SqgNeSGH88BcGYsCaFAYLUX4yoyK55gxAcF28
         oCFUcWaS8AyJNdimYBsktuXFlLXwURZ3ZyLulQwlQKbqa2lHbv0hlEqy5MizJzO76zfo
         OJHQ==
X-Forwarded-Encrypted: i=1; AL+hErHCqnyVc8HpoScjG4171Wn7bID5vcHdgqogJOzR/CqPJqXevYyJ8gzWKIS5v404Q9Yp+QlQef9CYz+CLrt91xuT@vger.kernel.org
X-Gm-Message-State: AB4q+uHS9xNGPz7FtLQYyTFuHv4Wk2JchwJWaFkD1P7lbhRo6TwbViBF
	7X+UqBHttSUK1/QY7z5LxJfvFp+jZd1wDBfoXbOPYhh2M7v9Qy0dl7vK2PPEK3+sT8EcbcZg/Bf
	ke+yJVYXTNpDr5K0JMqzOGLurFPPBOXAXhqIfmpM03n2x8VspeIq48JRNl73AziovaEGIr4Jp
X-Gm-Gg: AZFdTZdI6+nxT6fisS5djqKifZLy6LKTmMXylsd2sUhUifNlA/yXoSOPEn+XGiXWiqZ
	C1OvgRuS4kgHiaHElenijq1YogC9Je3j/gusBTybeEI/batKr3DjjxGLWl6h9V1qS4Hz/2Lr8bg
	lt/FMcCZbB9szgPGtZKTAAxHsfJHQ2LRIEwfwGcjbXqzQaO+okbufTP+IWQ/ua1cd2cxqHOf+z/
	vm7DZMf8KWDe29HJ9fC6vXGcqH94JyAXlCj1oNZ9M3/FCI7R2W4C+sfoMybz3xVypImBtyH04wa
	Qi8Cok1kE9eGy6TzM57URzQ6YK1WZNag93cowMbyGGw7LRjQUlQMRhAddrLTfK/VUAJ5WpZWWYv
	EHLpms8tIX+9XtD7/mn/rom12OkLM49WelmZr5Eluo5toARrlAMCRmsQUWImh/Ne67ROuaWyy66
	INDl8F6vTNcoFGYwM0XO4/HxanqmF2Gq17saz9YUcRmjD3Dc4ngyt37qF9HDoOgaufg/Q8WzqR
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384163785a.55.1797536747172;
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384159285a.55.1797536746691;
        Thu, 17 Dec 2026 11:45:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:32 +0200
Subject: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/ejVvuN3RT129WTBkqPPzidciSp2MtOINzQNf18jC3s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfbHHfyCLWo+oIzRLB6wA5uZjDjeAOlJAdE
 2BivWoK3IKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1byYB/sHmMJg1tYxP8mrIlpk0M5Jfrav0RBfYBK94SVducz6vMpm/BkmOr+56E6/654UrYvdE+C
 XBgC9tTlyN65jKRIV3Aln7wVGnGlCKC8SIwJesjSOv8EsAhWUzwtsIBbSUKIAUD7taYtmI6V+7Y
 smrCpD2w1nfs3eOJ1oqXgBZrzvOy/iIl+ie4K/n5rw1Twm9rb5GIf8wU1HXbDs3g2pKYkOU+K9h
 Rn/jiRoh04N5zkWvrFFoTxfj32xQOpLH2kDOufUI4w6SngVQNAabIZDcpMvAXYnFrxUs9mzG+rd
 tl4p4jorjAFT6pUnurYPeAkRajgsxgcUlo/AQyyhMjnJZBrt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: cS5OCoA34lx_caLMjiCGVCKCKybhHLUW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX3pI5UqSBK4WP
 RCa+ngoAnjWU5BsmxkKG63yN64e36cYsSo0WJwcarXswlVZqDhi9yFRZr3k4zFZPLT2nlx0I3Pj
 Un0LpzCajpWrJ3Y+L2sOz+66OWgue2a0egbv7s0O0s0OwaEmzjbpVNQS0WAmfsKD77bhEu4NWIU
 1nkqusieHfMqoS0b3i4E0oacqYMgNaTkcsZx54jI6HD8HjlcVRrdJm1KKfnCwVUvzFCGxtvTrcb
 4Ob6jkroPX76FqYcijTqTSEVlLeoyeQo9TpAUgkkC3EowySgyxz/4Mooqo/xwU2PfEts8ugMODf
 LzNdhr/JkyDVzu0ltMJ1TRQg7Ob2W6RYIWhKcHql0fmtsRnDmyhrd13gw0MEdRoDbxCSWTZK3zU
 NfyM4cXJmdlfYgKn3k85AlYQ+RaljFrxs6opbmYevm5vwkeFMaz5m+eaHHRL0eRr5FM+htR2ATK
 qntneZdrhRggohu20rQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX6mlp5GuB7NoW
 0fpZo/wFaQZj2Rm0bpTf1CjJTrs73UfyN3JvfUPCMdSMHyWaVgFhANDLYTeGoVTEz0MM/Rg8wB4
 RUiWBcsk90pp4QIXFZp65aOhgoQ1Kqk=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b243beb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: cS5OCoA34lx_caLMjiCGVCKCKybhHLUW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 64 +++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..fad99cc0bd8e 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,70 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4000>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx", "lmx";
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

