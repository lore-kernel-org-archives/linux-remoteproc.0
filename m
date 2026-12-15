Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360140;
	b=2Ogw0zfSITpWq0vRIT3IK95D2MkvrTzQdYFSCF3M0+J4CtfnqIo2QZD1Myc9r7+A6ME/
	 BzWF5U9GFMzDicxPJSFpXYr78OBbJ0mYwVBbWuTSm3DbHQ/5UEyBt0/NJh2xbgiz0WO2p
	 BU+tHfnB5J2KRBTI1+WQKXpMUZqKyzMZO5qVvBVaqDM21xwvq0QKqry8c1Cq9UM9/CyAF
	 eUMN/iCQs2Z9GC2dT0CPCGOtLe9Czp3mVcEmfPvNPRZv9b+RFm3UjadeTwAO+QT9Yr3MC
	 hxhmoqGEGL0VgunSx+74n8J01Qd4G46wEq048JEHbJNvrUKS6TYovUz+xwZkO0fjnsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360140;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+/ZORQzMWUFzmAE2TMmAHMqwjOymxWOGolTJwDAm8i4=;
	b=Iq0uwQAu4/9RmsF6cs45dn61nsmNmsunH73X4xzsY0ZmuolEKi2rvKRLla3g1QbwLLyW
	 jwnmJbwgyO9REaZ3LC3gLxC5DN54SAXuGJd6JjK+eUDkMRfj6t2YOQMaHfpV/PB/WymS7
	 Ha3BRKNxQpY1iclCVoGXgjq1EcOC1xL7BgQwA65s9TAZXX8eNrBDjr4PBHHvkvh0nb6ED
	 642/vOw/REy2ScAD0Bl4ZT7rENP+xUGTXnx9+xkD7rCoupohSDkc88oFtOkDu2nk0qCb9
	 o/dj+RLW4BKKlxjxtKlrlAFA0NOoLEV/M7FTTHsw7x9wLbJViLzS/BUhLpPTVc9cKag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c91ttYN3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0F7606A32C;
	Tue, 15 Dec 2026 18:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c91ttYN3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797360140;
	b=baYZl6GzKl+A75ZPiJbNSG2DadSSqRvF2pk/Fy2YG9d8kTSIjJugG+rrdyiML3O+SDoc
	 PKPxn352ht3O0rnggDGdozOzfz5IkAj5jroKF+wjegg9P0s4h7lONCJveSMzrBE2sZK+F
	 LC8CjTrzPPqjRaI/wClYN8CMDCQVq5liGrbA3YYV7TAqKFyo1aSK0md7BjFEF6upBhy5b
	 rB91fED7tPreKDMtykSNYyqurQYO/puNLx25dFJF9z7FxUaKUv51pkBhRKntcSwZyVesh
	 2Ql1xOftT+TZwN3vZNB+8evMd9wT02MfdeArXoDC4HWi3Zcovp5qCFSbZUxdHybVAbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797360140;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+/ZORQzMWUFzmAE2TMmAHMqwjOymxWOGolTJwDAm8i4=;
	b=RMdWg5yQN1YJl8cR4XFyANArklnp0u/u3SoXarGFPGn3J4Ftirsmjq2ep8unhYPmYPDV
	 bLTVmaR90zAxJGwskwfTo5jqXpdS5kabiEcYVCSxn8oj7NHhUjEwD3PJYb9fxNeGUE5Qk
	 EnIvYPjhRQH0y5lmJj69MoktPWEyGKbiyP/i+kNvVajf5iLw2laCN2WJJmv1Ng6E2AzY2
	 GUsara7F0QVlC/ybm3oWFCeUr/xhuuYSXXLM/H4IcxT0H44La2c4eqh563oDg3Q4VOez6
	 HZEUzGHrgBUgwVXjCGFse8wn4SazH05kZm7w92W+Hv49ygJmFYK+USYHQLQISrDjDRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72F101F00936;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360140;
	bh=+/ZORQzMWUFzmAE2TMmAHMqwjOymxWOGolTJwDAm8i4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c91ttYN3tbHvtU+/1iIGM2BTqMjNcMTtTGHe6+rfoJqS0TxzG7dk3h+CzzQIY38cZ
	 5XQ2T0lAXU30YYaPtCblpWbaRFxKoM9rhzHDSuQAxhzltBUrdE9CTPNEfoBnW9Euwi
	 mc45SIIo2Wk4T6FtvCTmfKeH8qCLjf2UckR2HoGbcS0wrBG1fh1PveKWPIhjq4T2pD
	 wGt7Hr55G7uLB33X47L1tsJsTrKP+K/VQiCZmBbqEmgRUH0Y9FnhPpwJ8eccakQJuF
	 yTUrN/d/uhJcUacolWRX7l1eNlcTf23BEvwXmXuBfFlZAa0bWyL5qsfpO8n0Kc/jZp
	 yMIWAkBtMCEzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C57B7542DC;
	Tue, 15 Dec 2026 18:42:18 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Subject: [PATCH v10 0/5] Add Initial Support For MSM8952, Add General
 Mobile Shamrock
Date: Tue, 15 Dec 2026 21:41:40 +0300
Message-Id: <20261215-msm8952-initial-support-v10-0-47ac8807958b@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33SzWrDMAwH8FcpPs9DUvy5095j7ODYSmtYk5J0Y
 aP03eeUsQbm9Cgh//xH9kVMPGaexMvuIkae85SHvhQITzsRD6Hfs8ypNAQBGfDg5XE6Oq9J5j6
 fc/iQ0+fpNIxnaSCA9pEYNYty+jRyl79u9Nt7qQ95Og/j9+2mGZfur4m0ac4oQQJbRdq6VpN6P
 Ybcf5Sxfv88jHuxwDOtMbONUcGsd7HMUUqMVaxZYYTbWFOw1psuNR2Td20VU38YAjxIpgrGMcW
 IIRqCWMX0CsMHyXTB0GkLVnlPXMfMCiO3jZklGdiUkmtjp+qYXWENbGO2YCFZ5ULkxupUxdwdQ
 9DbmCtYgxjYsetQ1R/A3zGCBzvzyz8zzMFGbzvj/2HX6/UHId4kLiwDAAA=
X-Change-ID: 20260909-msm8952-initial-support-60a059c2e15e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797360131; l=5759;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=whNyOWVHlyC+EQhtD1qbrJ15LCe7H91ShWmFDSo8ufo=;
 b=/czWIHihDurxdRsUljDQMpK7H5Z8S/KlPkPR/+WaG16wTysONlfHh2+qg8qTaGW0I3bx6hRZB
 v9CcczVgPQYDHkQk2XzN/mSpqmIS24xmZZy7wUfFn9SBHj6SawsWLzs
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org

MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.

Ported without uart connection. ramoops and usb
mainly used to debug.
USB is not enabled in this series because it
depends on the not yet upstreamed (and not developed by me)
pmi8950_smbcharger.

General Mobile shamrock display panel driver
is generated using MSM8916's mdss dsi panel
driver generator and tested with it. I didn't
include it.

Pinctrl driver was submitted and merged here:
https://lore.kernel.org/all/20260907-msm8952-pinctrl-v5-0-9a2d8d72ffdb@mainlining.org/

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
Changes in v10:
- Drop "output-high" from pin definetions (Konrad).
- Changed usb_phy ref clock from xo_board to rpm xo (Konrad).
- Changed subject line of device patch as Abel Vesa requested.
- Link to v9: https://patch.msgid.link/20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org

Changes in v9:
- Drop applied patches
- Rebased to next-20261201
- Link to v8: https://patch.msgid.link/20261105-msm8952-initial-support-v8-0-311ae8e8f14b@mainlining.org

Changes in v8:
- Change USB ASYNC and USB to USB DP and USB DM on mpm (Konrad).
- Removed mdss mpm as I saw problems related to it on my last tests.
- Changed thermals cooling maps from hot point to passive point (sashiko).
- Added tbu clock to mdp and gpu_iommu. (Konrad and sashiko).
- Dropped the "assisted-by LLM" from the msm8952.dtsi patch.
- Link to v7: https://patch.msgid.link/20261030-msm8952-initial-support-v7-0-ad748ace375d@mainlining.org

Changes in v7:
- Dropped the tsens sensors which was renamed at v6 and l2 sensor.
- Wired mdss mpm (sashiko).
- Changed size of master_stats addresses that exist on rpm_msg_ram from
  0x14 to 0x50 (sashiko).
- Renamed crypto_dma and usb_dma to cryptobam and usbbam.
- Changed device dts, si-en led label property to color and function
  properties and replaced multi-led function from indicator to status.
- Fixed hexagon_smsm interrupt, also added adsp_smsm.
- Added opp-tables to sdhci_1 and sdhci_2.
- Link to v6: https://patch.msgid.link/20261028-msm8952-initial-support-v6-0-e07ddd8bcf4c@mainlining.org

Changes in v6:
- Use one-per-line in SoC dtsi as Konrad requested.
- Drop unneeded dr_mode in usb as Konrad requested.
- Drop 1651200000 from pll_opp_table_c1 as Konrad requested.
- Added new patches for more msm8952 specific compatibles as Konrad
  requested.
- Renamed 'aoss0', 'modem', 'camera' sensors to generic names as Konrad
  requested.
- Drop clock-frequency from timer as Konrad requested.
- Switched passive and hot of cpu0-3-thermal trip types
- Link to v5: https://patch.msgid.link/20261011-msm8952-initial-support-v5-0-1857074992ec@mainlining.org

Changes in v5:
- Added opp table for spi and uart.
- Wired all i2c and spi power-domains
- Dropped default slope from thermal driver.
- Link to v4: https://patch.msgid.link/20261006-msm8952-initial-support-v4-0-ecdcc1ac620c@mainlining.org

Changes in v4:
- Dropped 1651200000 freq on cluster 1 because it depends on speedbin 3
  and speedbin is not included in this patch series
- Dropped applied patches
- Changed mdss_dsi0 power-domain to MDSS_GDSC
- Reformatted SoC dtsi file
- Added the remaining reserved-memory entries for not added parts
- Rename adsp_mem to adsp_fw_mem
- Drop the "ts-" prefix of touchscreen pinctrl in device dts.
- Link to v3: https://patch.msgid.link/20260921-msm8952-initial-support-v3-0-b96fd3fe298b@mainlining.org

Changes in v3:
- Improved GCC driver, also rewrote resets part
- Rewrote the dt-binding side of gcc
- Reformatted Device tree files with dt-check-style tool
- Added reset to sdhci1 and sdhci2
- Added cx regulator to gcc
- Added gcc commit messages that it is a derived driver
- Dropped adsp_mem, renamed lpass_mem to adsp_mem
- Changed tusb320 interrupt from rising to falling as downstream uses
- Link to v2: https://patch.msgid.link/20260916-msm8952-initial-support-v2-0-798c2602dde1@mainlining.org

Changes in v2:
- Changed device dts file as David's and Konrad's suggestions
- Removed accidental duplicated clock assigments and fixed wrong gcc gp1,gp2
  and gp3 parent_maps
- Updated commit messages to make it wrapped at 72 character.
- Fixed spi1 tlmm node naming
- Added remaining spi and i2c nodes
- Wired up mpm
- Add mmio-sram to rpm_msg_ram
- Reformatted msm8952.dtsi
- Removed rpmcc-msm8952 driver entry and replaced it with rpmcc-msm8976
- Merged sdhci tlmm pins to single nodes, now it is similar to existing SoCs
- Rebased to latest linux-next, now storage works
- Removed polling-delay properties from tsens
- Link to v1: https://lore.kernel.org/r/20260912-msm8952-initial-support-v1-0-0e742578b524@mainlining.org

---
Muzaffer Kadir (5):
      dt-bindings: sram: qcom,imem: Document MSM8952 compatible
      dt-bindings: clock: qcom,a53pll: Add MSM8952 compatible
      dt-bindings: remoteproc: qcom: adsp: Add MSM8952 ADSP compatible
      arm64: dts: qcom: Add initial support for MSM8952
      arm64: dts: qcom: msm8952: Add General Mobile Shamrock

 .../devicetree/bindings/clock/qcom,a53pll.yaml     |   25 +-
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |   33 +-
 .../devicetree/bindings/sram/qcom,imem.yaml        |    1 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 .../dts/qcom/msm8952-generalmobile-shamrock.dts    |  442 +++
 arch/arm64/boot/dts/qcom/msm8952.dtsi              | 2905 ++++++++++++++++++++
 6 files changed, 3383 insertions(+), 24 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260909-msm8952-initial-support-60a059c2e15e

Best regards,
--  
Muzaffer Kadir <muzafferkadir@mainlining.org>


