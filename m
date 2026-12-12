Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059162;
	b=v2OT7lHnGL1ewFzOLFN9l73Om+eMMyZNtrdqNpadS5gEBZBx3N9LHz3Gg3y8rJRs87G/
	 PoStaQCvVZ2NMEhKo7ME3JW86nUAfg29pvE6u/ji4DYhre3EXzsR9gAsJJYF4R3CfbWNI
	 OVCJIfGpHahUiwk0tWmkve3sqnFbD9+0MAFfoHWj09PAAjHzEhhA6l67+4LfeeE7huXiQ
	 hJ9oEybp6PONDCv/yBQ/58tv/PlUtM2wPi2anDCZIhngwQzdu8tEzh8isNxQ2MMXznKrJ
	 vP0BjtvIu/XzT26MWgwSD4F/XNbEK4AASNJp095Bp3RoNqDvbdbwh7xsnj6asFzINmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059162;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJsUTXchl/cA7/4RDpVOp9Ca9ytv5wmgyG1GN1gnN/c=;
	b=bVtxQyc6jY5OkL/X7qfm/7FCKCpicVlloN96FFhes7+96l8UXfTGYkWFt2KrRfrbJaIu
	 4jnD9X5mRiJmxjmlljTzAqOyfzKuI5agTR3p2eJcNru4qvHa7Kmmb3EgqEp1t+212B24Z
	 0QEtCWQxSdi51LHd2N/Z90vwPe6gRqIDTrW0GcEl17iBm3/ArwGG2o6He+E64WTDytjlF
	 lRyDQlLY9zrFaTBPDGxe/m+VlJthcg028Gag3Ibng2mAXwVbBHAxGQqdw+JggJeU6PK4m
	 yLWrVAXGWL/rNbU4L8w/y6N4g6VgOzF+9sZwor2sf4d75m+uj4+IiVCmOmSOerKaeCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggp281Th;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC10606A33E;
	Sat, 12 Dec 2026 07:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggp281Th
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797059162;
	b=dsTTJiTBXjhEB4Zt4d6RYJReizWO1ysobu7uT7lE59OlHL02iW5q77LZFfkPDWmzJ52S
	 ptLAJNTLYvuTEUWjOIPCQxzg5PJz5SmDFSwU5BpHXdr++pXWUC4UiK/GO6NVpnhjVOosW
	 B8C/4alHj6lIx0URRXNt0MqDvzfwJ7mW4oVdnVihMTVe7v31ryYVlH0R2kfpj8QQ4YqXC
	 1TGYotCJA8zUn9bc7dRWQhIWwTx1URComKf77noLXx4H5zIFFgFJAHAyAkVkpZuNRQiPw
	 ONfqLYrfSdlbXakrZZSEK01a54lXbkjqa2e3SoK3tU7X1Uh3HjX6C8bGm3Hqcymixug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797059162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJsUTXchl/cA7/4RDpVOp9Ca9ytv5wmgyG1GN1gnN/c=;
	b=PY2ShCoHesf+Ph93qXPFa9VVAG6zUNPRj+JChYD2Aat3MND4r0r4KmUpLrvsbLTK14Re
	 o7v53U2PQQ4jBIVddCul2CTaLPvlk5H1EA8ZThdIz/gW2da5pgpbcJwkp1SbatSuzCWwo
	 rldMSneI0xnFqD+Sal9CI3pxI0s0vENG+/pXO8cEEL85yWeye3fD34VJF1EoI/rmG3TZy
	 CHn1PW51gMncXY771mq3HRQEY/ScvyFRtSdZAvdLD7jV3RGJkvbA/y5Wk+l9FZFl+mpSN
	 IxgYlooBSWw7oPIBfxEmsqmnIXItLQ8X3BEZnfl+sEhCLuO36pR87YTGGJz1zNamO0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CFF71F01566;
	Sat, 12 Dec 2026 07:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059162;
	bh=SJsUTXchl/cA7/4RDpVOp9Ca9ytv5wmgyG1GN1gnN/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ggp281ThDlEO075HnvuIV3JzDNKlGSluxmfZ1hPnj2CSG8afXEm5sq2lLiL0r6Abl
	 gM3BJkRcfAKDzUk04jRGgZy6yDIJFNV8obG5+mP9Gg7m1Puw5nF7TC/ykwwSchzwGu
	 dVXSxLaS54lUb2N5FUGlaB97g6aPGy9RJ9G2ssWENxjBEMsX/noJoVozGauo5eDway
	 64RVF+VFZ1fd5z0PH53r5HGpqnxFYOlj50TThlLeRT4iR4qfwH7j1Zb0NO6JNbnvvm
	 eIPT9xgASxnmeMKvc8sOiwHz/LqbiYMcrae9dwtY7cybTfh3mmkpb1bA320j44AMAr
	 UiPAnkc9M3UyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D84AF52D19;
	Sat, 12 Dec 2026 07:06:00 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 08:06:01 +0100
Subject: [PATCH v2 3/3] arm64: dts: qcom: msm8937: Add ADSP remoteproc and
 APR nodes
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
Message-Id: <20261212-msm8937-adsp-v2-3-ea68e838b441@proton.me>
References: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
In-Reply-To: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797059159; l=3630;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=v/VGqUnkoFKZn+mjutctOxJ5iSnuDT8UI1KupP7qYe8=;
 b=nRDRtWRsPs6kpiQVb5j/K7/v7PKp33hD3tse5hgH/tAxjU4vGv6IQmidv0ffkWTe/Rs55I7YN
 hepBDp9XAFcCxbVcMue7hOjdMYg1uRKwcJqC2sssGhSX9kJ52kSvNcn
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the ADSP/LPASS remoteproc node with its SMD edge and APR
services to msm8937.dtsi.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 113 ++++++++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..ff0a663a7 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -8,6 +8,8 @@
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
+#include <dt-bindings/soc/qcom,apr.h>
+#include <dt-bindings/sound/qcom,q6asm.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -1840,6 +1842,117 @@ frame@b128000 {
 				status = "disabled";
 			};
 		};
+
+		lpass: remoteproc@c200000 {
+			compatible = "qcom,msm8937-adsp-pil";
+			reg = <0x0c200000 0x4040>;
+
+			interrupts-extended = <&intc GIC_SPI 293 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "xo";
+
+			power-domains = <&rpmpd RPMPD_VDDCX>;
+			power-domain-names = "cx";
+
+			memory-region = <&adsp_mem>;
+
+			qcom,smem-states = <&adsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			smd-edge {
+				interrupts = <GIC_SPI 289 IRQ_TYPE_EDGE_RISING>;
+
+				label = "lpass";
+				mboxes = <&apcs1 8>;
+				qcom,smd-edge = <1>;
+				qcom,remote-pid = <2>;
+
+				apr {
+					compatible = "qcom,apr-v2";
+					qcom,smd-channels = "apr_audio_svc";
+					qcom,domain = <APR_DOMAIN_ADSP>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					q6core: service@3 {
+						compatible = "qcom,q6core";
+						reg = <APR_SVC_ADSP_CORE>;
+					};
+
+					q6afe: service@4 {
+						compatible = "qcom,q6afe";
+						reg = <APR_SVC_AFE>;
+
+						q6afedai: dais {
+							compatible = "qcom,q6afe-dais";
+							#address-cells = <1>;
+							#size-cells = <0>;
+							#sound-dai-cells = <1>;
+						};
+
+						q6afecc: clock-controller {
+							compatible = "qcom,q6afe-clocks";
+							#clock-cells = <2>;
+						};
+					};
+
+					q6asm: service@7 {
+						compatible = "qcom,q6asm";
+						reg = <APR_SVC_ASM>;
+
+						q6asmdai: dais {
+							compatible = "qcom,q6asm-dais";
+							#address-cells = <1>;
+							#size-cells = <0>;
+							#sound-dai-cells = <1>;
+
+							dai@0 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA1>;
+								direction = <Q6ASM_DAI_RX>;
+							};
+
+							dai@1 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA2>;
+								direction = <Q6ASM_DAI_TX>;
+							};
+
+							dai@2 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA3>;
+								direction = <Q6ASM_DAI_RX>;
+							};
+
+							dai@3 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+								direction = <Q6ASM_DAI_RX>;
+								is-compress-dai;
+							};
+						};
+					};
+
+					q6adm: service@8 {
+						compatible = "qcom,q6adm";
+						reg = <APR_SVC_ADM>;
+
+						q6routing: routing {
+							compatible = "qcom,q6adm-routing";
+							#sound-dai-cells = <0>;
+						};
+					};
+				};
+			};
+		};
 	};
 
 	thermal_zones: thermal-zones {

-- 
2.56.1


