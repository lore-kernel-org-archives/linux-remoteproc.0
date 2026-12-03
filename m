Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269745;
	b=mzjeeGJzvwx3kGp6Fua+McLPQT70mJ4vSmCKHoI00yjI3YtLJKAnpQOG3jxG5W8C0T9j
	 xY19b9b6PLblChdh3aTZfbkRTWbVr+LcWZNZdStyaxeBXk+uWaex+dfJYBPbaAuQxk/PG
	 1DbJ5tq8LS+K5/CDmaNJtYSIfhBNxKlx15nIUavcQ+6nY7UN9kZ+RAYLmcv+mkkSbQH7X
	 WpMmTkkd9/QtBME9CFWVMoDkqTtbAMi47qIQOdDJepgG7GFWMlHQC+PPSWWxHu3YYU49b
	 uHfhPAFt68xg2TBQtWUBXqlS5BDkJ5PWT7hvSQRzJnJG6a+It0Gjh5EjB4fydq2HSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269745;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6zsTjnenH+6zk+w1I200qpkC3MLwcm48Jjfh+a0969w=;
	b=YJ7lDd4NS4EvwFtgs+9FCzWJ9c6CR4oQSzRXGn3CZ5o4x30a/70IfEEO5DoP/FH/AlMa
	 Vl4Gs8mgYPlP+Ba11AGWCxheAnIPNBsAKzR5RWxVwcR4q+fR5ee5t+Ks+czFfzSKmnATt
	 k88dd6mD3WcT5Y/ZBxCNGO7ZVjxlM8WvqW/epRLI80/YZZ1ilnMMWxiMoQNmbxv1pOEfv
	 vQyuZxDPHdVtjSGMnW04klsMaNUYsivY+CuQ8FNuz+ymtFa1dI32F0JBUy9GMOm/qeVdZ
	 uyON8iK0MGblEC7rN88y2xUUcdZBoq7a8tLyYJqXa+2vURNrXXwggHv6J1FbNnhYs9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MTYNcj/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF266606A687;
	Thu,  3 Dec 2026 03:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTYNcj/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BB41F00896;
	Thu,  3 Dec 2026 03:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269745;
	bh=6zsTjnenH+6zk+w1I200qpkC3MLwcm48Jjfh+a0969w=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MTYNcj/ioj4vAOcdLzu1HJaDsorm1PfFN82sMEDgDaL+6h/fB7/0SVR9VdNNfKoas
	 IzYEPvizEpstjBDIeeul9dEc5vu9pW2J5X8v7T4WRGZt9geN9rXxGIg2mapTRuuLXP
	 7HjOGTEWjloWnzcOI063GPZxWOniQelpnPavD/wZfGuIaqokmJ2q14O6uL7uTt5HdG
	 46Cn9CfH/qUezw9XKRm297APZEBwWIPhfaKAGXYkWeYk5oIDqwJaUfQ6y9C8/oRnyQ
	 +3Gbxzvx+Z2TQJN6Ep7J2/piKv5W/aAMYZ9lHlDLm3h4KdzIwzXvspKO5Jg1mRStbx
	 MdP6Aea4DZqBQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Andy Gross <agross@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Richard Acayan <mailingradian@gmail.com>
Subject: Re: (subset) [PATCH v3 0/9] ADSP for SDM670 and sound on Google Pixel 3a
Date: Wed,  2 Dec 2026 21:48:34 -0600
Message-ID: <179626972528.564856.17295088640908413753.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107022453.159341-1-mailingradian@gmail.com>
References: <20261107022453.159341-1-mailingradian@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Fri, 06 Nov 2026 21:24:44 -0500, Richard Acayan wrote:
> This series adds a user for the SDM660 sound support code [1]. It also
> adds the ADSP remoteproc for SDM670.
> 
> [1] https://lore.kernel.org/r/20260730174353.108023-1-mailingradian@gmail.com
> 
> Changes since v2 (https://lore.kernel.org/r/20261003175659.23536-1-mailingradian@gmail.com):
> - stop using fallback compatible and add lcx power domain (3-5/9)
> - move lpass codec bclk from sdm670-google-common.dtsi to sdm670.dtsi
>   (5/9, 9/9)
> - reformat q6dsp dts (5/9)
> - set flags for codec interrupts (7/9)
> - move "qcom,..." properties to board dtsi (7/9, 9/9)
> - add review tags (6/9)
> 
> [...]

Applied, thanks!

[5/9] arm64: dts: qcom: sdm670: add adsp
      commit: 2334f8419168336614b03c2279639614e5e94fb1
[6/9] arm64: dts: qcom: sdm670-google: enable adsp
      commit: 25e3e24ae3b02e1543981474a3387a987bdd0687
[7/9] arm64: dts: qcom: pm660l: add analog audio codec
      commit: ea7d19685166c74b08e1a990ad63f1c2eb18eef8
[8/9] arm64: dts: qcom: sdm670: add digital audio codec
      commit: f1c870040c17eaf67b34243c1b4863feee02bb60
[9/9] arm64: dts: qcom: sdm670-google: add sound card
      commit: 32cc7f38df582e528796de641753e001be75d880

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
