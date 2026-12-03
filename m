Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327602;
	b=nNy6RJ2oxRq1bSBhCeqiUVOiVrGGiBrxnfdfB/kMVFz6q/lbzNJ3u2qgUuM20GhmmrCT
	 e4XnhqXsA1Bqj1YaZeUyDUIACsOPviDV6xUhYO61cTkc5Fs3+B7flcnR30H2wBo+4b/kL
	 kDguK4A8u8fB8FotQh4vrR/zEyCdtlxpNoutzuDFL/hdYnz1D1g8uc3H1hib8PSA1ie7L
	 OOkeHvc2+5a+hC3P0TCddXAljlFEdgCHsgVETwmk1jMTwZgRRBfUkzIm4Uk2BOTO8Ttrr
	 M6O6JRsrZgyau/thEVJrTSCpw45q+FofDDZ231NAzIK1rkGtWzL7gdtbL2bsKsc5Xiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mIm5ACnrRf6kav6ucfZleC+3nuuKvwC1Qu5i+V6Ozrc=;
	b=ARo8932yB0FFZmV9PaH7VxHFLhRe1BZ6Pt7/iz8WVbf4pBgwVENKzLJD5IPcsKB9iwIN
	 ib816m/2wTPNORVU7NSJ0f8WSNgciFNb0LjHgUIPQf5/a3AYyPjShCpC0oL/NjS8N4nHZ
	 /Oy0nz11YMP2Vxcd87EzS9c4HHsZt1lK+f5mSyH0LS8aJFX/xhnLGjcthXz468GW2RXU+
	 MbVkZoRgQqwnu9Z4y9M1ARHGrgIS6Q9OCHAg1Aw1kpmLgQjKVGWRAJmR3P33/KgAR0AEj
	 Kzo4vqIz+bruBAVfAn/9VyVHulcXMRYTUJhmO1ZdPyyijgzf65PrOo7aBHtZWLAUpSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d76+1Xvg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9492606A695;
	Thu,  3 Dec 2026 19:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d76+1Xvg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796327602;
	b=Sc9vg7RbPuAVhaFgr+GjfgR0JfHT6ZDAbwPcMsfjxOh9xLCqEpnZhWmxPOmlixViKIc2
	 l5td3xdbomfG5WIjngfrzuU+pyMP+ezbwFfa2k1QNzkqdPuuQQ7MH7oZrOjg/7pKVogl9
	 f0Ab3YuvsouuQJfB74Cb+YOPEY09p2B0LBluEn5bZFvqU6GIVu7mWbs7R/pki+NxjBGWO
	 PPsIeLA4nmtC0GU5KJA4Rsny1bONHrmIjH8sua2yVKFM6dIURUMmsWb7WJjxj3TDGtyt2
	 Tj1azMJ+WWUA8mezJJNm98CgpAw/g2aihAURPfxM/N5cVXKoERC0dXVA7ASV/ziYrlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796327602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mIm5ACnrRf6kav6ucfZleC+3nuuKvwC1Qu5i+V6Ozrc=;
	b=GvWYCjkyf6jE5d5F1iPz6L1Ka0OEUPujmqBUtiRrlV6PpGCE3NZleOkjeJGHC+7GKUzp
	 RiDdD/1CLujdMcDXqAnNx9Z3ShMl1TJxvUA0fatN7y92SfJoiwQDySHaJ1Vq4gvwCAkmh
	 8anRtEY/b+hi/Y7CcnPVUf3e9lNJQFn3OecNq0EICghi34LX7t8MLgjg40v8engpoKehr
	 9YEAB6wfeIml/x+jpbGZxD0XBtFC7BjdVywdXLFcGzsSXD752bxckEVgoIC1rKlESF7PL
	 mlS3usrC3NP9S9WjHEtVzQc/YZY59oH8PK+pP2vR6bqgrXcelNiRxtbTPOk12YAT3gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F31191F000C2;
	Thu,  3 Dec 2026 19:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327602;
	bh=mIm5ACnrRf6kav6ucfZleC+3nuuKvwC1Qu5i+V6Ozrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d76+1XvgFd4u8p3gQLAC9m7RL5+fc4aXXb38R8C7EnboWAJ7xlrkYMohBQwFIQPEg
	 PrFWtNtTW4Gf0q+XrGxEWP31gmLlPwr9ebiA4q8uniCkn1hG9qlP2O7RMAAg+sq1wE
	 jmbaCP7BRMly7MNz2ewvLDNMr9/ijXOXFe5P8FCmRQOkf4t/C5qAKsezB7RCZKobST
	 3PxGLicYxiLk6iPvv8FkGoP5NA9RjXaCd7P/sAF6vnSQyVOF0wwM3DJQniK9vRY4Pk
	 v06tl2faUjVcbDDOHYQLYbn/wT6b8H+EgBsfO5nVNUPZ//oU/z7BMWP56TpPsUGQOF
	 yEUHHYfWUZg1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79A084FADD;
	Thu,  3 Dec 2026 19:53:20 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Thu, 03 Dec 2026 20:53:18 +0100
Subject: [PATCH v4 3/3] arm64: dts: qcom: sdm845-google: Require modem
 socinfo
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
Message-Id: <20261203-modemsmem-v4-3-49279fa61909@ixit.cz>
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
In-Reply-To: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Miro Mraz <mraz.miro@seznam.cz>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=WOt1y6lqqAQq7TI9wS5enn5EOBop9czmqqq67w18ibc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrEciuMLW+U6JrBe3GsaAT7XHw1CVe7NyqaH7Yv
 QUX3zXaTGWJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxHIrgAKCRBgAj/E00kg
 cvPSD/9D/+UV+BOU5xC3a2xizYee1h9rTL0oPQTXdNHh/jGt4T9qSeGzjtGn/fJPpwqsquYTalX
 +jeWfGoqNEYn8dHDXLJgT2tC/MJa9+oGwh2wFkcvzItouJdPDshtZljei2t3hYkblPxEAJ6TCcE
 kg5/4qCCxrVRDJ6ZJvMdbx+LgY3mMk1+fX5V0qHXBFlQLpghkSlwWKHPe5US6iqknyNwD6IIGhV
 lYjm2nAS8yveJ6Ly7JHM5mi8/UBzWNYm6kD5iu5s94iQvcUeADP2dW2bWi2OczrUT5CRixYLm5R
 c8ur/U3bpKKWSeSCCWzeGgt0y5nq914utepHUpDA/dhaUloZ/nw62XF7pwZnwl1de+PpJHITfV5
 dhaFirj29rAJrORM3Jw4Fp+b9k9h2bGSXzs0FBom+JnfXway7KO3nd7T9TBq1fIITvu8JrjeKfj
 RwFsvEyyun5KLNCqIXnPFOgK4WMYvbjZxdiIkJxmMt3bfYvdFJGLhb52zHVfcEM3MBgedVvGOcP
 xwBkylC61D4nB1ccA3cSqxWlrUlhGGUgixlOD1IVxxQfHdUKQkST0cTc3LdQJkUCErw2yTILu3C
 V7ch35N/O9lw3EP5UWRc8yVajP7pq8filoKk6UNNJC649oOv9fDYlY9QJyMNifsggNoPnURWUna
 9XltAzJ4VHxCaAw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The modem firmware on the Google Pixel 3 and Pixel 3 XL reads the SoC
platform information from the first vendor-reserved SMEM item before
booting. Add the google,require-socinfo property to the MSS remoteproc
node so the MSS driver publishes it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
index 3c9656b88b696..0a18d9a124566 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
@@ -426,16 +426,18 @@ &ipa {
 &mdss {
 	status = "okay";
 };
 
 &mss_pil {
 	firmware-name = "qcom/sdm845/Google/blueline/mba.mbn",
 			"qcom/sdm845/Google/blueline/modem.mbn";
 
+	google,require-socinfo;
+
 	status = "okay";
 };
 
 &pm8998_gpios {
 	volume_up_gpio: vol-up-active-state {
 		pins = "gpio6";
 		function = "normal";
 		input-enable;

-- 
2.55.0


