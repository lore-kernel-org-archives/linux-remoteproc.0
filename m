Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219370;
	b=ScNKTzpcw0/BXGRIZ7FAuOyDwpZqemrMinySGEvaXK5mQeB19gEFyyji3Fv5UjhFzsF9
	 jwOzcSMH0XYprzyakad4U1Qi/QMB+FuBJbfjUS/A8O0NhS+5L54/1kUG6izzHMFh9YD8X
	 N35G2xBG/xRMVX6vU8b12vCE3s79ca2CPS7qPS8yS/VMBJJbBWEX9cnivIv+x52IExaZ5
	 gST07IIUt3OkVy6pWnVstzxdsHEvPVZAPPdkuupVZ+6dTBxD1it8mq3G0tTeye5Nn+hO1
	 HPoGjs/QlLZB224ZejDXX8JyCqqEq4Mg+tKzL50HHXVEtqy3Qe3c8ajY/X+v+j7/CsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219370;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zNHWO0zekh/a98grMkPYwq2ChIncRyY84xKpD8zjRsI=;
	b=0meqGLIaqp35elpIKNGC0kRUvBWpRu25sEu/NvFTnu6QNSzY/N+hjBEeqDxhwp7jG4N+
	 DXD3M8Wo9PE/8+whnqU5B6IUHT4o61+g9tFkXhc06qnDCNOB+EMOSQMHJqOiajjmAoMJb
	 Lt+Rx2iS4zctBQ++Fzv7phkN3jtZVNHEOPX3QkULv4yGCAmBWm8vPN3SzsLzVnKc476+y
	 +AZX7ispEaVs28tORVnFBJfMHjqUO2OToIOQsfylNhfnZfFFSU/iBV3mLPsrYdUt8ZpOO
	 qVbdZyswY47yk9BM+w8KKFcc+fi5PESKJQ2ybDf7O6HVoxaAyjiMpfC0K8xC7u3Gung==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctDrlIVr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3249B606A31A;
	Wed,  2 Dec 2026 13:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctDrlIVr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796219370;
	b=DfhQGY9Jo7weiBB2Yv3kSq+qdKj6G3ayzlTYjGIhNkiSuMoai1huw0gzGYeazaD8KmEV
	 CQukMWA1roGTNHB3bkEvIoXeAw42UTok6PRUJjNVzM/8MTWR4blKpawC4nQGzrTTxTSW0
	 pMF5hcQPU800znFI7sJZqDKShYuIQ4LswP1GsCKwcq5CC+cyfcYdE7yf/9u7ZRjnMf/aM
	 oZzN+Y0jbklE9B6jJD2ZIhUCOvl5eIf53KRdLKQlPBSnLTgm2ia7tyFlBFOQmRLOPVKEj
	 7uYbr+cWsPBgJNqEajfmur1naw58lUabUsRxa4IYkgxp5AvOdHoJ20HPeH9IUn+nXRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796219370;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zNHWO0zekh/a98grMkPYwq2ChIncRyY84xKpD8zjRsI=;
	b=bCYiTLTR+HHT3VFRtdx6Jo21BpkV11ld/9pXJknq7UljqfozaBqrl0agthqT/O3S/Lwk
	 SRbrkE75PrUXW9qHLJba/vnfuBtIOpF0IBloYJD7q/K/PUbVdJz5ZQ0RtW0AexDC0FjcW
	 JVaS+kHvMESKjJ42lWoiJL1TWfm8vW1xWB9HlbU+0z/Ldyq4XSNacNKjVA4b4zakLN0AJ
	 zyQ+IIGgQ/gUXexHRSUge9eLdiJy1aElkqgFACycHnc7TjtgoRMsK0k5j7/3Kxw5/jnZQ
	 FteX4F7etfXgErSNZ4UakCd+IoH8IizVio72ZiK35KJ3viFQ7hV+GaMOeNCVP3UY/9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C3F81F00932;
	Wed,  2 Dec 2026 13:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219370;
	bh=zNHWO0zekh/a98grMkPYwq2ChIncRyY84xKpD8zjRsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ctDrlIVrzy8r2lWpJV2QtKzdyzGP4fpu6mWN5Ac654wWhKASFgljiV9vUC6zP6wzz
	 yf+Ijt2zZurhFfjsNkoa3r6VEHcMJcoIRC0MZvA1T9uwKbE8gg9LXhpzyaCrUqx+sO
	 lAdpEpdMTCcaBybel9oMB+gaKssRQSCBLCPGucWmPlmIqbLi3HufiUM+d5Tiai71J4
	 i6Gkq03z3NntCVLKOTeid5h7trXApRoD7JYW4/sY+mzgvilk0aPoNsTrvIYY21jyYm
	 XEaS/Cj21I4nNyO9m2QQZlHJO497fMSBYOu2aqrv2ku+wr98tiyUtWBm38PCUDzu0H
	 pSrWDm9Bc7SeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF1A54F442;
	Wed,  2 Dec 2026 13:49:20 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Wed, 02 Dec 2026 14:49:21 +0100
Subject: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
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
Message-Id: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
In-Reply-To: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Val Packett <val@packett.cool>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796219360; l=1332;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=T6QC90bpAtkxE1RmGfxTZyihCKMoZnAq9BBsDsWeWxM=;
 b=8Nr25EYHxxezf47FhENGQubUPm80XNIvN8g2qZNZCh9GPM7SVtHHT0GtVBt/3LHpQKKYeeApz
 jCsI7+ed7qxAsBDsOMIRKqCU+0duTf1nwj/5mPHP+G/3FCQXIuSwSZf
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
"s1: unsupportable voltage range: 1287500-1050000uV".

The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
data. The two entries differ in nothing else. Changing the pronto-v2 data
instead would break older msm8916 DTs, which give it a real MX regulator.

Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc node")
Reported-by: Luca Weiss <luca@lucaweiss.eu>
Closes: https://github.com/msm8974-mainline/linux/issues/15
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f300de74c47d..240e92a8618b 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -766,7 +766,7 @@ rng@f9bff000 {
 		};
 
 		pronto: remoteproc@fb204000 {
-			compatible = "qcom,pronto-v2-pil", "qcom,pronto";
+			compatible = "qcom,pronto-v1-pil", "qcom,pronto";
 			reg = <0xfb204000 0x2000>, <0xfb202000 0x1000>, <0xfb21b000 0x3000>;
 			reg-names = "ccu", "dxe", "pmu";
 

-- 
2.43.0


